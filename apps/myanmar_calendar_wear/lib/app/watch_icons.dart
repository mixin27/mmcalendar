import 'package:material_ui/material_ui.dart' show Icons, IconData;
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The watch's icons, as on the phone (`AppIcons`): Lucide outlines, with
/// Material's filled glyphs where filled means something.
abstract final class WatchIcons {
  /// Call first thing in `main()`. Lucide ships a font per stroke weight;
  /// this lets the build shrink the unused ones to one glyph each instead
  /// of the web app downloading about 3 MB of them at startup.
  static void shrinkFonts() => LucideIcons.forceCompileTimeTreeShaking();

  static const IconData globe = LucideIcons.globe;
  static const IconData moon = LucideIcons.moon;
  static const IconData circle = LucideIcons.circle;
  static const IconData event = LucideIcons.calendarDays;
  static const IconData sparkles = LucideIcons.sparkles;
  static const IconData checkCircle = LucideIcons.circleCheck;
  static const IconData error = LucideIcons.circleAlert;
  static const IconData starFilled = Icons.star_rounded;
  static const IconData circleFilled = Icons.circle;
  static const IconData checkCircleFilled = Icons.check_circle;
}
