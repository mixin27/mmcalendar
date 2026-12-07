import 'package:flutter/foundation.dart';

/// What the app runs on, for features that only some platforms have.
///
/// Uses [defaultTargetPlatform], so tests can set
/// `debugDefaultTargetPlatformOverride`.
abstract final class Platforms {
  /// Android or iOS: home-screen widgets, app icons, background tasks and
  /// automatic backups.
  static bool get isMobile =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// macOS, Windows or Linux, outside the browser.
  static bool get isDesktop =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux);

  /// Firebase (analytics, crash reports, Remote Config, Studio AI) has no
  /// Windows or Linux setup, so it is skipped there.
  static bool get hasFirebase =>
      kIsWeb ||
      (defaultTargetPlatform != TargetPlatform.windows &&
          defaultTargetPlatform != TargetPlatform.linux);
}
