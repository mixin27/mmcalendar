import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_core/shared_core.dart';

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  void on(TargetPlatform platform) =>
      debugDefaultTargetPlatformOverride = platform;

  test('phones are mobile and have Firebase', () {
    for (final p in [TargetPlatform.android, TargetPlatform.iOS]) {
      on(p);
      expect(Platforms.isMobile, isTrue, reason: '$p');
      expect(Platforms.isDesktop, isFalse, reason: '$p');
      expect(Platforms.hasFirebase, isTrue, reason: '$p');
    }
  });

  test('desktops are not mobile; only macOS has Firebase', () {
    on(TargetPlatform.macOS);
    expect(Platforms.isMobile, isFalse);
    expect(Platforms.isDesktop, isTrue);
    expect(Platforms.hasFirebase, isTrue);
    for (final p in [TargetPlatform.windows, TargetPlatform.linux]) {
      on(p);
      expect(Platforms.isDesktop, isTrue, reason: '$p');
      expect(Platforms.hasFirebase, isFalse, reason: '$p');
    }
  });
}
