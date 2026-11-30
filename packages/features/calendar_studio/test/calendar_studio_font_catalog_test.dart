import 'dart:io';

import 'package:calendar_studio/calendar_studio.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final pubspec = File('pubspec.yaml').readAsStringSync();

  test('every catalog font has files, listed as assets, and a licence', () {
    final files = CalendarStudioFontCatalog.debugFiles;
    // The fonts load when Studio opens, not from a pubspec `fonts:` list.
    expect(pubspec, isNot(contains('\n  fonts:')));
    for (final font in CalendarStudioFontCatalog.fonts) {
      if (font.family == 'Noto Sans Myanmar') continue;
      expect(files[font.family], isNotEmpty, reason: font.id);
    }
    for (final paths in files.values) {
      for (final path in paths) {
        expect(File(path).existsSync(), isTrue, reason: path);
        final dir = path.substring(0, path.lastIndexOf('/') + 1);
        expect(pubspec, contains('- $dir\n'), reason: dir);
      }
    }
    for (final dir in Directory(
      'assets/fonts',
    ).listSync().whereType<Directory>()) {
      expect(
        File('${dir.path}/OFL.txt').existsSync(),
        isTrue,
        reason: dir.path,
      );
    }
  });

  test('bundled families resolve to the package and fall back to Myanmar', () {
    expect(
      CalendarStudioFontCatalog.resolve('Fraunces'),
      'packages/calendar_studio/Fraunces',
    );
    expect(
      CalendarStudioFontCatalog.resolve('Noto Sans Myanmar'),
      'Noto Sans Myanmar',
    );

    final serif = CalendarStudioFontCatalog.style(
      family: 'Lora',
      weight: FontWeight.w700,
    );
    expect(
      serif.fontFamilyFallback!.first,
      CalendarStudioFontCatalog.serifMyanmar,
    );
    expect(serif.fontVariations, [const FontVariation('wght', 700)]);

    final sans = CalendarStudioFontCatalog.style(family: 'Sora');
    expect(
      sans.fontFamilyFallback!.first,
      CalendarStudioFontCatalog.sansMyanmar,
    );

    final staticFace = CalendarStudioFontCatalog.style(family: 'Spectral');
    expect(staticFace.fontVariations, isNull);
  });
}
