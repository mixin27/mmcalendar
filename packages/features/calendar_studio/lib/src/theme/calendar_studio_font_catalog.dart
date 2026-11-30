import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';

/// A font Calendar Studio bundles (SIL Open Font License).
class CalendarStudioFont {
  const CalendarStudioFont(
    this.id,
    this.family, {
    this.serif = true,
    this.variable = true,
    this.myanmar = false,
  });
  final String id;
  final String family;
  final bool serif;

  /// Weight comes from the `wght` axis instead of separate files.
  final bool variable;

  /// Has Myanmar glyphs; every other font is Latin-only and relies on the
  /// Myanmar fallback for Myanmar text.
  final bool myanmar;
}

/// Resolves block font names to the package's bundled families.
///
/// Templates store a plain family name (e.g. `Fraunces`) in block style; this
/// maps it to `packages/calendar_studio/Fraunces`, applies weight through the
/// variable axis, and picks a Myanmar fallback that matches the face (serif
/// display fonts fall back to Noto Serif Myanmar, sans to Noto Sans Myanmar).
abstract final class CalendarStudioFontCatalog {
  static const package = 'calendar_studio';

  static const fonts = [
    CalendarStudioFont(
      'noto-serif-myanmar',
      'Noto Serif Myanmar',
      variable: false,
      myanmar: true,
    ),
    CalendarStudioFont('cormorant-garamond', 'Cormorant Garamond'),
    CalendarStudioFont('fraunces', 'Fraunces'),
    CalendarStudioFont(
      'bricolage-grotesque',
      'Bricolage Grotesque',
      serif: false,
    ),
    CalendarStudioFont('space-grotesk', 'Space Grotesk', serif: false),
    CalendarStudioFont('spectral', 'Spectral', variable: false),
    CalendarStudioFont('libre-caslon-text', 'Libre Caslon Text'),
    CalendarStudioFont('lora', 'Lora'),
    CalendarStudioFont('sora', 'Sora', serif: false),
    CalendarStudioFont('italiana', 'Italiana', variable: false),
    CalendarStudioFont('newsreader', 'Newsreader'),
    CalendarStudioFont('crimson-pro', 'Crimson Pro'),
    CalendarStudioFont('petrona', 'Petrona'),
    CalendarStudioFont('bitter', 'Bitter'),
  ];

  /// Numerals in calendar grids, matching the Studio design system.
  static const numberFamily = 'Fraunces';

  static const serifMyanmar = 'packages/$package/Noto Serif Myanmar';

  /// Provided by the host app (bundled in apps/myanmar_calendar).
  static const sansMyanmar = 'Noto Sans Myanmar';

  /// Each bundled family's files, loaded by [ensureLoaded] (not declared
  /// as pubspec fonts, so the web app doesn't download them at startup).
  static const _files = <String, List<String>>{
    'Cormorant Garamond': [
      'assets/fonts/cormorantgaramond/CormorantGaramond-Variable.ttf',
      'assets/fonts/cormorantgaramond/CormorantGaramond-Italic-Variable.ttf',
    ],
    'Fraunces': [
      'assets/fonts/fraunces/Fraunces-Variable.ttf',
      'assets/fonts/fraunces/Fraunces-Italic-Variable.ttf',
    ],
    'Bricolage Grotesque': [
      'assets/fonts/bricolagegrotesque/BricolageGrotesque-Variable.ttf',
    ],
    'Space Grotesk': ['assets/fonts/spacegrotesk/SpaceGrotesk-Variable.ttf'],
    'Spectral': [
      'assets/fonts/spectral/Spectral-Regular.ttf',
      'assets/fonts/spectral/Spectral-Italic.ttf',
      'assets/fonts/spectral/Spectral-Bold.ttf',
    ],
    'Libre Caslon Text': [
      'assets/fonts/librecaslontext/LibreCaslonText-Variable.ttf',
    ],
    'Lora': ['assets/fonts/lora/Lora-Variable.ttf'],
    'Sora': ['assets/fonts/sora/Sora-Variable.ttf'],
    'Italiana': ['assets/fonts/italiana/Italiana-Regular.ttf'],
    'Newsreader': [
      'assets/fonts/newsreader/Newsreader-Variable.ttf',
      'assets/fonts/newsreader/Newsreader-Italic-Variable.ttf',
    ],
    'Crimson Pro': ['assets/fonts/crimsonpro/CrimsonPro-Variable.ttf'],
    'Petrona': ['assets/fonts/petrona/Petrona-Variable.ttf'],
    'Bitter': ['assets/fonts/bitter/Bitter-Variable.ttf'],
    'Noto Serif Myanmar': [
      'assets/fonts/notoserifmyanmar/NotoSerifMyanmar-Regular.ttf',
      'assets/fonts/notoserifmyanmar/NotoSerifMyanmar-SemiBold.ttf',
      'assets/fonts/notoserifmyanmar/NotoSerifMyanmar-Bold.ttf',
    ],
  };

  static Future<void>? _loading;

  /// [_files], for the test that checks they exist.
  @visibleForTesting
  static Map<String, List<String>> get debugFiles => _files;

  /// Registers the bundled fonts with the engine, once; Studio waits for
  /// it before drawing. Each family is registered as
  /// `packages/calendar_studio/<family>`, the name [resolve] gives.
  static Future<void> ensureLoaded() =>
      debugSkipLoading ? Future.value() : _loading ??= _load();

  /// Widget tests don't load the fonts: the engine's fonts-changed frame
  /// would outlive short tests, and goldens draw text as blocks anyway.
  @visibleForTesting
  static bool debugSkipLoading = false;

  static Future<void> _load() async {
    await Future.wait([
      for (final MapEntry(key: family, value: files) in _files.entries)
        () async {
          final loader = FontLoader('packages/$package/$family');
          for (final file in files) {
            loader.addFont(rootBundle.load('packages/$package/$file'));
          }
          try {
            await loader.load();
          } on Object catch (e) {
            // A missing face falls back to the default font.
            debugPrint('Could not load $family: $e');
          }
        }(),
    ]);
  }

  static CalendarStudioFont? byFamily(String? family) {
    for (final font in fonts) {
      if (font.family == family) return font;
    }
    return null;
  }

  /// The family name Flutter needs: bundled fonts get the package prefix.
  static String? resolve(String? family) =>
      byFamily(family) == null ? family : 'packages/$package/$family';

  static List<String> fallbackFor(String? family) {
    final font = byFamily(family);
    return font == null || !font.serif
        ? const [sansMyanmar, serifMyanmar]
        : const [serifMyanmar, sansMyanmar];
  }

  /// Adds the bundled fonts' OFL licences to the app's licence page.
  static void registerLicenses() {
    LicenseRegistry.addLicense(() async* {
      for (final font in fonts) {
        final folder = font.family.toLowerCase().replaceAll(' ', '');
        final text = await rootBundle.loadString(
          'packages/$package/assets/fonts/$folder/OFL.txt',
        );
        yield LicenseEntryWithLineBreaks([
          'Calendar Studio · ${font.family}',
        ], text);
      }
    });
  }

  /// Font fields for a text style: family, Myanmar fallback, and weight on
  /// the variable axis when the face has one.
  static TextStyle style({
    String? family,
    FontWeight weight = FontWeight.w400,
    bool italic = false,
  }) {
    final font = byFamily(family);
    return TextStyle(
      fontFamily: resolve(family) ?? sansMyanmar,
      fontFamilyFallback: fallbackFor(family),
      fontWeight: weight,
      fontStyle: italic ? FontStyle.italic : FontStyle.normal,
      fontVariations: font?.variable ?? false
          ? [FontVariation.weight(weight.value.toDouble())]
          : null,
    );
  }
}
