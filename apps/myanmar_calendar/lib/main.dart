import 'dart:async';
import 'dart:io';

import 'package:calendar/calendar.dart';
import 'package:calendar_studio/calendar_studio.dart'
    show CalendarStudioFontCatalog;
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:home_widgets/home_widgets.dart';
import 'package:home_widget/home_widget.dart' show HomeWidget;
import 'package:integrations_database/integrations_database.dart';
import 'package:integrations_firebase/integrations_firebase.dart';
import 'package:settings/settings.dart' show SkyLocationStore;
import 'package:shared_core/shared_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart'
    show AppIcon, AppIcons, AppTextStyles;
import 'package:workmanager/workmanager.dart';
import 'package:timezone/data/latest.dart' as tz;

import 'app.dart';
import 'background_tasks.dart';
import 'services/auto_backup.dart';
import 'config/bloc_observer.dart';
import 'config/di_setup.dart' as app_di;
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();

  if (!kIsWeb && Platform.isIOS) {
    await HomeWidget.setAppGroupId(homeWidgetAppGroupId);
  }

  LicenseRegistry.addLicense(() async* {
    final String license = await rootBundle.loadString(
      'assets/fonts/google_fonts/OFL.txt',
    );
    yield LicenseEntryWithLineBreaks(<String>['google_fonts'], license);
  });
  CalendarStudioFontCatalog.registerLicenses();
  AppTextStyles.registerLicenses();

  // Set up Bloc observer
  Bloc.observer = AppBlocObserver();

  ErrorWidget.builder = (FlutterErrorDetails details) {
    return ErrorBoundary.errorWidget(details);
  };

  try {
    // Ensure startup begins from a clean service locator state.
    await app_di.resetDependencies();

    await _configureSystemUI();

    final firebaseInitialized = await _initializeFirebaseWithConsent();
    await app_di.initializeDependencies(
      firebaseInitialized: firebaseInitialized,
    );
    await _initializeMyanmarCalendar();
    await _prewarmCalendarStartupData();
    runApp(const MyanmarCalendarApp());
    unawaited(_runPostLaunchInitialization());
  } catch (error, stackTrace) {
    debugPrint('❌ Startup bootstrap failed: $error\n$stackTrace');
    runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Failed to initialize app. Please restart.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _prewarmCalendarStartupData() async {
  try {
    final getCalendarMonth = app_di.getIt<GetCalendarMonth>();
    final now = DateTime.now();
    final monthsToWarm = <DateTime>[
      DateTime(now.year, now.month - 1, 1),
      DateTime(now.year, now.month, 1),
      DateTime(now.year, now.month + 1, 1),
    ];

    final stopwatch = Stopwatch()..start();
    await Future.wait(
      monthsToWarm.map((month) => getCalendarMonth(month)),
    ).timeout(
      const Duration(milliseconds: 1200),
      onTimeout: () {
        debugPrint('⚠️ Calendar prewarm timeout, continuing startup');
        return const [];
      },
    );
    stopwatch.stop();
    debugPrint(
      '✅ Calendar prewarm finished in ${stopwatch.elapsedMilliseconds}ms',
    );
  } catch (error, stackTrace) {
    debugPrint('⚠️ Failed to prewarm calendar data: $error\n$stackTrace');
  }
}

/// Kept so it keeps listening: writes an automatic backup when one is due
/// and the app comes back to the front.
AppLifecycleListener? _autoBackupListener;

Future<void> _runPostLaunchInitialization() async {
  if (app_di.getIt.isRegistered<AutoBackup>()) {
    final autoBackup = app_di.getIt<AutoBackup>();
    unawaited(autoBackup.runIfDue());
    _autoBackupListener ??= AppLifecycleListener(
      onResume: () => unawaited(autoBackup.runIfDue()),
    );
  }
  try {
    tz.initializeTimeZones();
  } catch (error) {
    debugPrint('⚠️ Failed to initialize timezone database: $error');
  }

  // Background work (widget refresh, auto backup) runs on phones only.
  if (Platforms.isMobile) {
    try {
      debugPrint('🔧 Initializing WorkManager...');
      await Workmanager().initialize(appCallbackDispatcher);
      if (app_di.getIt.isRegistered<AutoBackup>()) {
        await app_di.getIt<AutoBackup>().ensureScheduled();
      }
    } catch (error) {
      debugPrint('⚠️ Failed to initialize WorkManager: $error');
    }
  }

  if (Platforms.isMobile) {
    if (Platform.isAndroid) {
      await _syncBackgroundLogs();
    }
    await _initializeWidgetUpdates();
  }
}

Future<bool> _initializeFirebaseWithConsent() async {
  // There is no Firebase app for Windows or Linux: no analytics, crash
  // reports or Studio AI there.
  if (!Platforms.hasFirebase) return false;
  try {
    debugPrint('🔧 Initializing Firebase...');

    final firebaseBootstrap = FirebaseConsentBootstrap();
    await firebaseBootstrap.initialize(
      options: DefaultFirebaseOptions.currentPlatform,
      database: DatabaseModule.createDatabase(),
      enableDebugLogging: !kReleaseMode,
      analyticsEventPrefix: 'app_',
    );
    firebaseBootstrap.registerCrashHandlers();

    debugPrint('✅ Firebase initialized');
    return true;
  } catch (e, stack) {
    debugPrint('❌ Error initializing Firebase: $e\n$stack');
    return false;
  }
}

// Initialize Myanmar Calendar with saved settings
Future<void> _initializeMyanmarCalendar() async {
  try {
    final database = app_di.getIt<AppDatabase>();
    final settingsDao = database.settingsDao;
    final calendarSettings = await database.calendarDao.getOrCreateSettings();

    final holidayOverridesPort = app_di.getIt<HolidayOverridesPort>();

    var calendarLanguage = await settingsDao.getSetting(
      StorageKeys.calendarLanguage,
    );
    if (calendarLanguage == null || calendarLanguage.isEmpty) {
      // First launch: the calendar starts in the app language (Myanmar or
      // English). After that the two settings change independently.
      calendarLanguage = (await _firstLaunchAppLanguage(settingsDao)) == 'my'
          ? Language.myanmar.code
          : Language.english.code;
      await settingsDao.setSetting(
        StorageKeys.calendarLanguage,
        calendarLanguage,
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(StorageKeys.calendarLanguage, calendarLanguage);
    }
    // Settings › Location, for sunrise and moon times.
    await SkyLocationStore.load();
    final useDeviceTimezone =
        await settingsDao.getBoolSetting(StorageKeys.useDeviceTimezone) ?? true;
    // Home widgets read Prefer Shan Year from here, also in the background.
    await (await SharedPreferences.getInstance()).setBool(
      StorageKeys.showShanCalendar,
      await settingsDao.getBoolSetting(StorageKeys.showShanCalendar) ?? true,
    );

    // Configure Myanmar Calendar with saved settings
    applyMyanmarCalendarRuntimeConfig(
      baseConfig: CalendarConfig(
        timezoneOffset: calendarSettings.timezoneOffset,
        sasanaYearType: calendarSettings.sasanaYearType,
        calendarType: calendarSettings.calendarType,
        gregorianStart: calendarSettings.gregorianStart,
        defaultLanguage: calendarSettings.defaultLanguage.isEmpty
            ? Language.english.code
            : calendarSettings.defaultLanguage,
      ),
      language: Language.fromCode(calendarLanguage),
      useDeviceTimezone: useDeviceTimezone,
      customHolidayRules: holidayOverridesPort.getCustomHolidayRules(),
      disabledHolidays: holidayOverridesPort.getDisabledHolidays(),
      disabledHolidaysByYear: holidayOverridesPort.getDisabledHolidaysByYear(),
      disabledHolidaysByDate: holidayOverridesPort.getDisabledHolidaysByDate(),
      cacheProfile: MyanmarCalendarCacheProfile.highPerformance,
    );

    // Background widget refreshes can't open Remote Config or the
    // database; give them the same calendar settings and overrides.
    await WidgetBackgroundCache.save(
      await SharedPreferences.getInstance(),
      calendarConfig: CalendarConfig(
        timezoneOffset: calendarSettings.timezoneOffset,
        sasanaYearType: calendarSettings.sasanaYearType,
        calendarType: calendarSettings.calendarType,
        gregorianStart: calendarSettings.gregorianStart,
        defaultLanguage: calendarSettings.defaultLanguage.isEmpty
            ? Language.english.code
            : calendarSettings.defaultLanguage,
      ),
      holidayConfig: app_di.getIt<HolidayConfigPort>().getHolidayConfig(),
    );

    debugPrint('✅ Myanmar Calendar initialized with saved settings');
  } catch (e) {
    // If loading fails, use defaults
    applyMyanmarCalendarRuntimeConfig(
      baseConfig: const CalendarConfig(),
      language: Language.myanmar,
      cacheProfile: MyanmarCalendarCacheProfile.highPerformance,
    );
    debugPrint('⚠️ Myanmar Calendar initialized with defaults: $e');
  }
}

// Sync background logs to Firebase
Future<void> _syncBackgroundLogs() async {
  try {
    debugPrint('📊 Syncing background logs to Firebase...');

    final prefs = app_di.getIt<SharedPreferences>();
    final analyticsService = app_di.getIt<AnalyticsPort>();
    final crashlyticsService = app_di.getIt<CrashlyticsPort>();

    final logSyncService = BackgroundLogSyncService(
      analyticsService: analyticsService,
      crashlyticsService: crashlyticsService,
      prefs: prefs,
    );

    // Sync logs from background tasks
    await logSyncService.syncLogsToFirebase();

    // Log statistics
    final stats = logSyncService.getBackgroundStats();
    debugPrint('📊 Background task statistics:');
    debugPrint('  Success: ${stats['success_count']}');
    debugPrint('  Errors: ${stats['error_count']}');
    debugPrint('  Last update: ${stats['last_update'] ?? 'never'}');
    debugPrint('  Health: ${logSyncService.getHealthStatusMessage()}');

    // Log health status to analytics
    await analyticsService.logAppStarted(
      backgroundHealth: logSyncService.isBackgroundHealthy()
          ? 'healthy'
          : 'unhealthy',
      backgroundSuccessCount: stats['success_count'] as int,
      backgroundErrorCount: stats['error_count'] as int,
      lastUpdate: stats['last_update'] as String?,
    );
  } catch (e, stackTrace) {
    debugPrint('⚠️ Failed to sync background logs: $e');
    final crashlyticsService = app_di.getIt<CrashlyticsPort>();
    await crashlyticsService.recordException(
      exception: e,
      stackTrace: stackTrace,
      reason: 'Failed to sync background logs on app start',
    );
  }
}

// Initialize widget updates
Future<void> _initializeWidgetUpdates() async {
  try {
    // Import the repository from DI
    final widgetRepository = app_di.getIt<WidgetRepository>();
    final analyticsService = app_di.getIt<AnalyticsPort>();

    // Prime widget data/timeline on every startup so first-time widget adds
    // already have content without requiring manual refresh.
    await widgetRepository.refreshWidget();
    // From now on, colour and event changes rewrite the widgets' data.
    app_di.getIt<WidgetSync>().start();

    final isWidgetActive = await widgetRepository.isWidgetActive();

    // Schedule best-effort background refreshes (native date rollover handles
    // daily redraws even when WorkManager is delayed).
    if (isWidgetActive) {
      await widgetRepository.scheduleWidgetUpdates();
      await analyticsService.logWidgetInteraction(
        widgetName: 'home_screen_widget',
        actionType: 'updated_on_app_start',
      );
      debugPrint('✅ Home widgets active, background updates scheduled');
    } else {
      debugPrint(
        'ℹ️ No home widgets installed, but widget data has been initialized',
      );
    }
  } catch (e) {
    debugPrint('⚠️ Failed to initialize widget updates: $e');
  }
}

/// Configure system UI overlays and orientation
Future<void> _configureSystemUI() async {
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Configure system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // Enable edge-to-edge mode
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
}

// Error handling widget
class ErrorBoundary extends StatelessWidget {
  final Widget child;
  final String? errorMessage;

  const ErrorBoundary({super.key, required this.child, this.errorMessage});

  @override
  Widget build(BuildContext context) {
    return child;
  }

  static Widget errorWidget(FlutterErrorDetails details) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppIcon(AppIcons.error, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                'Oops! Something went wrong',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Please restart the app',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              if (kDebugMode)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    details.exception.toString(),
                    style: const TextStyle(fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The stored app language, or on first launch the device's (Myanmar or
/// English), saved so the interface and the calendar start out matching.
Future<String> _firstLaunchAppLanguage(SettingsDao settingsDao) async {
  final stored = await settingsDao.getSetting(StorageKeys.appLanguage);
  if (stored != null && stored.isNotEmpty) return stored;
  final device = PlatformDispatcher.instance.locale.languageCode;
  final language = device == 'my' ? 'my' : 'en';
  await settingsDao.setSetting(StorageKeys.appLanguage, language);
  return language;
}
