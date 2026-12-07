import 'dart:async';
import 'dart:developer';

import 'package:app_links/app_links.dart';

import 'package:converter/converter.dart';
import 'package:calendar/calendar.dart';
import 'package:calendar_studio/calendar_studio.dart'
    show CalendarStudioFontCatalog;
import 'package:shared_core/shared_core.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';
import 'package:events/events.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:holidays/holidays.dart';
import 'package:integrations_database/integrations_database.dart'
    show webStorageIsTemporary;
import 'package:onboarding/onboarding.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_widget/home_widget.dart';
import 'package:home_widgets/home_widgets.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart'
    show MyanmarCalendar;
import 'package:shared_localizations/shared_localizations.dart';
import 'package:settings/settings.dart';
import 'package:views/views.dart';

import 'config/di_setup.dart';
import 'config/router.dart';

class MyanmarCalendarApp extends StatelessWidget {
  const MyanmarCalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Calendar feature
        BlocProvider(
          create: (context) =>
              getIt<CalendarBloc>()..add(LoadCalendarMonth(DateTime.now())),
        ),

        // Settings feature
        BlocProvider(
          create: (context) => getIt<SettingsBloc>()..add(const LoadSettings()),
        ),

        // Views feature
        BlocProvider(create: (context) => getIt<ViewsBloc>()),

        // Converter feature
        BlocProvider(create: (context) => getIt<ConverterBloc>()),

        // Events feature
        BlocProvider(
          create: (context) =>
              getIt<UserEventsBloc>()..add(const LoadAllEvents()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<EventCategoriesBloc>()..add(const LoadEventCategories()),
        ),
      ],
      child: _AppContent(),
    );
  }
}

class _AppContent extends StatefulWidget {
  @override
  State<_AppContent> createState() => _AppContentState();
}

class _AppContentState extends State<_AppContent> {
  StreamSubscription<Uri?>? _widgetClicks;
  StreamSubscription<Uri>? _sharedLinks;

  @override
  void initState() {
    super.initState();
    // Widget taps open the app at the right place (mmcalendar:// links).
    // Home-screen widgets exist only on phones; there's no plugin to ask
    // on the web or on desktop.
    if (Platforms.isMobile) {
      HomeWidget.initiallyLaunchedFromHomeWidget().then(_openWidgetLink);
      _widgetClicks = HomeWidget.widgetClicked.listen(_openWidgetLink);
    }
    // Shared event links (mmcalendar://add-event?e=…) opened from a chat or
    // a scanned QR code. Widget links arrive above, so only these are taken
    // here. On the web the link is the page's own address.
    if (!kIsWeb) {
      _sharedLinks = AppLinks().uriLinkStream.listen((uri) {
        if (uri.scheme == EventShare.scheme && uri.host == EventShare.host) {
          _openWidgetLink(uri);
        }
      }, onError: (Object e) => log('Link failed: $e'));
    }
  }

  @override
  void dispose() {
    _widgetClicks?.cancel();
    _sharedLinks?.cancel();
    super.dispose();
  }

  void _openWidgetLink(Uri? uri) {
    final location = WidgetLinks.locationFor(uri);
    if (location == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => router.go(location));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SettingsBloc, SettingsState>(
      listenWhen: (prev, curr) {
        if (curr is! SettingsLoaded) {
          return false;
        }
        if (prev is! SettingsLoaded) {
          return true;
        }
        return prev.settings.calendarLanguage !=
                curr.settings.calendarLanguage ||
            prev.settings.appLanguage != curr.settings.appLanguage ||
            prev.settings.calendarConfig != curr.settings.calendarConfig;
      },
      listener: (context, state) {
        if (state is! SettingsLoaded) {
          return;
        }
        _syncMyanmarCalendarRuntime(state.settings);
      },
      buildWhen: (prev, curr) {
        if (prev is SettingsLoaded && curr is SettingsLoaded) {
          return prev.settings.themeMode != curr.settings.themeMode ||
              prev.settings.appStyle != curr.settings.appStyle ||
              prev.settings.customColors != curr.settings.customColors ||
              prev.settings.themePreset != curr.settings.themePreset ||
              prev.settings.appLanguage != curr.settings.appLanguage ||
              prev.settings.calendarLanguage !=
                  curr.settings.calendarLanguage ||
              prev.settings.calendarConfig != curr.settings.calendarConfig ||
              // Read below: the text size and the calendar scope.
              prev.settings.easyReading != curr.settings.easyReading ||
              prev.settings.englishWesternDates !=
                  curr.settings.englishWesternDates;
        }
        return true;
      },
      builder: (context, settingsState) {
        // Get theme mode from settings
        ThemeMode themeMode = ThemeMode.system;
        if (settingsState is SettingsLoaded) {
          log(settingsState.settings.themeMode.toString());
          themeMode = settingsState.settings.themeMode;
        }

        final settings = settingsState is SettingsLoaded
            ? settingsState.settings
            : null;
        // Light and dark are resolved separately so "System" follows the
        // device in both directions.
        final schemes = ThemePresets.schemesFor(
          settings?.themePreset ?? 'modern',
          custom: settings?.customColors,
        );
        final appStyle = settings?.appStyle ?? AppStyle.automatic;

        // Sync with Telegram theme if available
        // final telegramBgColor = getIt<TelegramService>()
        //     .getThemeBackgroundColor();
        // final telegramColor = Color(
        //   int.parse(telegramBgColor.replaceFirst('#', '0xff')),
        // );

        final lightTheme = AppTheme.build(
          style: appStyle,
          colorScheme: schemes.light,
        );
        final darkTheme = AppTheme.build(
          style: appStyle,
          colorScheme: schemes.dark,
        );
        // "Follow app" widgets use these colours (phones only).
        if (Platforms.isMobile) {
          getIt<WidgetSync>().updateAppPalette(
            lightTheme.extension<AppTokens>()!,
            darkTheme.extension<AppTokens>()!,
          );
        }

        final locale = settingsState is SettingsLoaded
            ? Locale(settingsState.settings.appLanguage)
            : Locale('en');

        // No key tied to the theme: changing style, mode or colours
        // restyles in place and keeps every tab's navigation stack.
        return MaterialApp.router(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeMode,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: locale,
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);
            final width = mediaQuery.size.width;
            final content = MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: appTextScaler(
                  mediaQuery.textScaler,
                  width: width,
                  easyReading: settings?.easyReading ?? false,
                ),
              ),
              // Calendar data follows the calendar language; the interface
              // follows [locale].
              child: CalendarLanguageScope(
                language:
                    settings?.calendarLanguage ??
                    MyanmarCalendar.currentLanguage,
                englishWesternDates: settings?.englishWesternDates ?? false,
                // flutter_mmcalendar widgets (the date picker) follow the
                // same language, the app's style and its calendar config.
                child: AppMyanmarCalendarScope(
                  language:
                      settings?.calendarLanguage ??
                      MyanmarCalendar.currentLanguage,
                  clearStyle: context.isClearStyle,
                  colors: _calendarColors(context),
                  firstDayOfWeek:
                      AppMyanmarCalendarScope.weekdayFromMyanmarIndex(
                        settings?.firstDayOfWeek ?? 1,
                      ),
                  // Grid themes draw numbers in Studio's bundled typefaces.
                  child: CalendarFontScope(
                    resolve: _calendarFont,
                    // Packages still on package:flutter/material.dart
                    // (markdown_widget, printing...)
                    // read the legacy Theme and MaterialLocalizations; the
                    // bridge maps ours onto them. Routes, dialogs and sheets
                    // are all inside [child].
                    // ignore: deprecated_member_use, a temporary bridge until those packages move
                    child: MaterialUiCompatibilityBridge(
                      child: child ?? const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            );
            return _AppStartupGuard(
              child: kIsWeb ? _WebStorageWarning(child: content) : content,
            );
          },
          routerConfig: router,
        );
      },
    );
  }

  void _syncMyanmarCalendarRuntime(AppSettingsEntity settings) {
    final config = settings.calendarConfig;
    final holidayOverridesPort = getIt<HolidayOverridesPort>();
    applyMyanmarCalendarRuntimeConfig(
      baseConfig: config,
      language: settings.calendarLanguage,
      useDeviceTimezone: settings.useDeviceTimezone,
      customHolidayRules: holidayOverridesPort.getCustomHolidayRules(),
      disabledHolidays: holidayOverridesPort.getDisabledHolidays(),
      disabledHolidaysByYear: holidayOverridesPort.getDisabledHolidaysByYear(),
      disabledHolidaysByDate: holidayOverridesPort.getDisabledHolidaysByDate(),
      cacheProfile: MyanmarCalendarCacheProfile.highPerformance,
    );
    // Holiday reminders are written in these languages; rescheduling also
    // picks up holiday rule changes.
    unawaited(
      getIt<HolidayReminders>().configure(
        calendarLanguage: settings.calendarLanguage,
        appLocale: Locale(settings.appLanguage),
      ),
    );
  }
}

class _AppStartupGuard extends StatefulWidget {
  final Widget child;

  const _AppStartupGuard({required this.child});

  @override
  State<_AppStartupGuard> createState() => _AppStartupGuardState();
}

class _AppStartupGuardState extends State<_AppStartupGuard> {
  bool _didStartUpdateCheck = false;
  bool _updateCheckCompleted = false;
  bool _requiredUpdateDialogOpen = false;
  bool _routedToWelcome = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didStartUpdateCheck) return;
    _didStartUpdateCheck = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkRequiredUpdate();
    });
  }

  Future<void> _checkRequiredUpdate() async {
    final updatePort = getIt<AppUpdatePort>();
    final updateInfo = await updatePort.checkForUpdate();

    if (!mounted) return;

    if (updateInfo.isRequired) {
      _requiredUpdateDialogOpen = true;
      await _showRequiredUpdateDialog(updatePort, updateInfo);
      _requiredUpdateDialogOpen = false;
    }

    _updateCheckCompleted = true;
    _maybeRouteToWelcome();
  }

  Future<void> _showRequiredUpdateDialog(
    AppUpdatePort updatePort,
    AppUpdateInfo initialInfo,
  ) async {
    var updateInfo = initialInfo;
    final l10n = AppLocalizations.of(context);

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return PopScope(
          canPop: false,
          child: StatefulBuilder(
            builder: (dialogContext, setDialogState) {
              final details = <String>[updateInfo.message];
              final releaseNotes = updateInfo.releaseNotes?.trim() ?? '';
              if (releaseNotes.isNotEmpty) {
                details.add(releaseNotes);
              }

              return AlertDialog(
                title: Text(updateInfo.title),
                content: Text(details.join('\n\n')),
                actions: [
                  TextButton(
                    onPressed: () async {
                      final refreshedInfo = await updatePort.checkForUpdate(
                        forceRefresh: true,
                      );
                      if (!dialogContext.mounted) return;

                      if (!refreshedInfo.isRequired) {
                        Navigator.of(dialogContext).pop();
                        return;
                      }

                      setDialogState(() {
                        updateInfo = refreshedInfo;
                      });
                    },
                    child: Text(l10n?.checkAgain ?? 'Check Again'),
                  ),
                  FilledButton(
                    onPressed: () async {
                      final launched = await updatePort.launchUpdate(
                        updateInfo,
                      );
                      if (!dialogContext.mounted || launched) return;
                      ScaffoldMessenger.of(dialogContext).showSnackBar(
                        SnackBar(
                          content: Text(
                            l10n?.unableToOpenUpdatePage ??
                                'Unable to open the update page.',
                          ),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    child: Text(l10n?.updateNow ?? 'Update Now'),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  void _maybeRouteToWelcome() {
    if (!mounted || !_updateCheckCompleted || _requiredUpdateDialogOpen) {
      return;
    }

    final settingsState = context.read<SettingsBloc>().state;
    if (settingsState is! SettingsLoaded) return;
    if (_routedToWelcome) return;
    _routedToWelcome = true;

    final onboarding = getIt<OnboardingStore>();
    unawaited(
      onboarding
          .migrate(
            madeConsentChoice: settingsState.settings.hasShownConsentDialog,
          )
          .then((_) {
            if (onboarding.completed) return;
            final currentPath = router.routeInformationProvider.value.uri.path;
            if (currentPath != RoutePaths.welcome) {
              router.go(RoutePaths.welcome);
            }
          }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingsBloc, SettingsState>(
      listenWhen: (_, state) => state is SettingsLoaded,
      listener: (context, _) => _maybeRouteToWelcome(),
      child: widget.child,
    );
  }
}

TextStyle _calendarFont(String family, FontWeight weight) =>
    CalendarStudioFontCatalog.style(family: family, weight: weight);

/// The app's design tokens as the colours flutter_mmcalendar widgets use.
AppCalendarColors _calendarColors(BuildContext context) {
  final t = context.tokens;
  return AppCalendarColors(
    brightness: Theme.of(context).brightness,
    accent: t.accent,
    onAccent: t.onAccent,
    accentSoft: t.accentSoft,
    surface: t.surface,
    fill: t.fill,
    label: t.label,
    secondaryLabel: t.secondaryLabel,
    separator: t.separator,
    holiday: t.holiday,
    sabbath: t.sabbath,
    moon: t.moon,
  );
}

/// The app's text size: the system's, at most 1.3× (1.15× on narrow
/// phones). With Settings › Easy reading it is at least 1.3× and at most
/// 1.5× (1.3× narrow). Calendar grid cells clamp their own text further.
TextScaler appTextScaler(
  TextScaler system, {
  required double width,
  bool easyReading = false,
}) {
  final narrow = width < 360;
  if (!easyReading) {
    return system.clamp(maxScaleFactor: narrow ? 1.15 : 1.3);
  }
  const floor = 1.3;
  final factor = system.scale(10) / 10;
  return TextScaler.linear(
    factor < floor ? floor : factor,
  ).clamp(maxScaleFactor: narrow ? 1.3 : 1.5);
}

/// Web only: a strip above the app while the browser keeps nothing (see
/// [webStorageIsTemporary]), so people don't lose work without warning.
class _WebStorageWarning extends StatefulWidget {
  const _WebStorageWarning({required this.child});

  final Widget child;

  @override
  State<_WebStorageWarning> createState() => _WebStorageWarningState();
}

class _WebStorageWarningState extends State<_WebStorageWarning> {
  var _dismissed = false;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: webStorageIsTemporary,
      child: widget.child,
      builder: (context, temporary, child) {
        if (!temporary || _dismissed) return child!;
        final l10n = AppLocalizations.of(context);
        final colors = Theme.of(context).colorScheme;
        return Column(
          children: [
            Material(
              color: colors.errorContainer,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 4, 8),
                  child: Row(
                    children: [
                      AppIcon(AppIcons.warning, color: colors.onErrorContainer),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l10n?.webStorageTemporary ??
                              "This browser isn't keeping your data.",
                          style: TextStyle(color: colors.onErrorContainer),
                        ),
                      ),
                      IconButton(
                        tooltip: l10n?.dismiss ?? 'Dismiss',
                        color: colors.onErrorContainer,
                        icon: const AppIcon(AppIcons.close),
                        onPressed: () => setState(() => _dismissed = true),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: child!,
              ),
            ),
          ],
        );
      },
    );
  }
}
