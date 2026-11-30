import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'web_install.dart';

extension type _Install(JSObject _) implements JSObject {
  external _Prompt? get prompt;
  external set prompt(_Prompt? value);
  external bool get installed;
}

extension type _Prompt(JSObject _) implements JSObject {
  @JS('prompt')
  external JSPromise<JSAny?> show();
  external JSPromise<_Choice> get userChoice;
}

extension type _Choice(JSObject _) implements JSObject {
  external String get outcome;
}

_Install? get _install => globalContext['mmcInstall'] as _Install?;

bool get _standalone {
  final media = globalContext
      .callMethod<JSObject>(
        'matchMedia'.toJS,
        '(display-mode: standalone)'.toJS,
      )
      .getProperty<JSBoolean>('matches'.toJS)
      .toDart;
  final navigator = globalContext['navigator'] as JSObject;
  final iosStandalone = navigator['standalone'];
  return media ||
      (iosStandalone.isA<JSBoolean>() && (iosStandalone as JSBoolean).toDart);
}

bool get _iosSafari {
  final navigator = globalContext['navigator'] as JSObject;
  final agent = (navigator['userAgent'] as JSString).toDart;
  final ios =
      RegExp('iPhone|iPad|iPod').hasMatch(agent) ||
      // iPadOS reports a Mac; touch tells them apart.
      (agent.contains('Macintosh') &&
          ((navigator['maxTouchPoints'] as JSNumber?)?.toDartInt ?? 0) > 1);
  // Other iOS browsers can't add to the home screen the same way.
  final otherBrowser = RegExp('CriOS|FxiOS|EdgiOS').hasMatch(agent);
  return ios && !otherBrowser;
}

WebInstallKind installKind() {
  try {
    final install = _install;
    if (_standalone || (install?.installed ?? false)) {
      return WebInstallKind.none;
    }
    if (install?.prompt != null) return WebInstallKind.prompt;
    if (_iosSafari) return WebInstallKind.iosSteps;
  } on Object {
    // Not the app's index.html (tests, other hosts).
  }
  return WebInstallKind.none;
}

Future<bool> showPrompt() async {
  final install = _install;
  final prompt = install?.prompt;
  if (install == null || prompt == null) return false;
  await prompt.show().toDart;
  final choice = await prompt.userChoice.toDart;
  // A prompt can be shown only once.
  install.prompt = null;
  return choice.outcome == 'accepted';
}
