import 'package:flutter/foundation.dart' show visibleForTesting;

import 'web_install_stub.dart'
    if (dart.library.js_interop) 'web_install_web.dart'
    as impl;

/// How this browser lets the web app be installed.
enum WebInstallKind {
  /// Already installed, or not on the web: nothing to offer.
  none,

  /// The browser's own install prompt is ready (Chrome, Edge, Android).
  prompt,

  /// iPhone or iPad Safari: Share › Add to Home Screen, by hand.
  iosSteps,
}

/// Installing the web app as an app (a PWA). index.html keeps the
/// browser's install offer (`beforeinstallprompt`) in `window.mmcInstall`.
abstract final class WebInstall {
  static WebInstallKind get kind => debugKind ?? impl.installKind();

  /// Shows the browser's install prompt; true when the person installs.
  static Future<bool> prompt() => debugPrompt?.call() ?? impl.showPrompt();

  /// Stand in for the browser in tests.
  @visibleForTesting
  static WebInstallKind? debugKind;
  @visibleForTesting
  static Future<bool> Function()? debugPrompt;
}
