import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart';
import 'package:integrations_database/integrations_database.dart';

import 'firebase_analytics/core/analytics/analytics_config.dart';
import 'firebase_analytics/core/crashlytics/crashlytics_config.dart';
import 'firebase_analytics/core/firebase_service.dart';

/// Consent values used to configure Firebase collection behavior.
final class FirebaseConsentSettings {
  const FirebaseConsentSettings({
    required this.enableAnalytics,
    required this.enableCrashlytics,
  });

  final bool enableAnalytics;
  final bool enableCrashlytics;
}

/// Handles Firebase setup with persisted consent.
final class FirebaseConsentBootstrap {
  const FirebaseConsentBootstrap();

  static const String _analyticsConsentKey = 'enable_analytics';
  static const String _crashlyticsConsentKey = 'enable_crashlytics';

  /// How long [loadConsent] waits for the database before starting with
  /// both off.
  static const consentReadTimeout = Duration(seconds: 3);

  Future<FirebaseConsentSettings> loadConsent({AppDatabase? database}) async {
    final appDatabase = database ?? DatabaseModule.createDatabase();
    final settingsDao = appDatabase.settingsDao;

    // Off until the user turns them on (onboarding or Settings › Privacy
    // & Data). The native SDKs also start disabled, from the Android
    // manifest and iOS Info.plist, so nothing is sent before this runs.
    //
    // Runs before runApp, so it mustn't wait forever: on web the database
    // can take long to open, or never answer, which left a blank page.
    // Without an answer in time both stay off.
    final (analyticsConsent, crashlyticsConsent) = await (
      settingsDao.getSetting(_analyticsConsentKey),
      settingsDao.getSetting(_crashlyticsConsentKey),
    ).wait.timeout(consentReadTimeout, onTimeout: () => (null, null));

    return FirebaseConsentSettings(
      enableAnalytics: (analyticsConsent ?? 'false').toLowerCase() == 'true',
      enableCrashlytics:
          (crashlyticsConsent ?? 'false').toLowerCase() == 'true',
    );
  }

  Future<void> initialize({
    required FirebaseOptions options,
    AppDatabase? database,
    bool enableDebugLogging = !kReleaseMode,
    String analyticsEventPrefix = 'app_',
  }) async {
    final consent = await loadConsent(database: database);

    await FirebaseService.initialize(
      firebaseOptions: options,
      analyticsConfig: AnalyticsConfig(
        enableCollection: consent.enableAnalytics,
        enableDebugLogging: enableDebugLogging,
        eventPrefix: analyticsEventPrefix,
      ),
      crashlyticsConfig: CrashlyticsConfig(
        enableCollection: consent.enableCrashlytics,
        enableDebugLogging: enableDebugLogging,
      ),
      enableDebugLogging: enableDebugLogging,
    );
  }

  /// Registers global Flutter/Platform error forwarding to Crashlytics.
  ///
  /// Crashlytics doesn't run on web, so there errors go to the browser
  /// console instead, release builds included; before, they were dropped.
  void registerCrashHandlers() {
    if (kIsWeb) {
      FlutterError.onError = (FlutterErrorDetails details) =>
          FlutterError.dumpErrorToConsole(details, forceReport: true);
      PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
        // ignore: avoid_print
        print('Uncaught error: $error\n$stack');
        return true;
      };
      return;
    }

    final crashlytics = FirebaseService.crashlytics;

    FlutterError.onError = (FlutterErrorDetails details) {
      if (kReleaseMode) {
        crashlytics.recordFlutterFatalError(details);
      } else {
        FlutterError.presentError(details);
      }
    };

    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      if (kReleaseMode) {
        crashlytics.recordError(error, stack, fatal: true);
      } else {
        debugPrint('Platform error: $error\n$stack');
      }

      return true;
    };
  }
}
