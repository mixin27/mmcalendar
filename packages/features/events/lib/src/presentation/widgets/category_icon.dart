import 'package:material_ui/material_ui.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

/// The icon for a category's stored icon name. The names are saved in the
/// database and backups, so they stay Material's even though the icons
/// aren't.
IconData categoryIcon(String iconName) => switch (iconName) {
  'person' => AppIcons.person,
  'work' => AppIcons.work,
  'auto_awesome' => AppIcons.sparkles,
  'family_restroom' => AppIcons.family,
  'favorite' => AppIcons.heart,
  'school' => AppIcons.school,
  'sports' => AppIcons.sports,
  'restaurant' => AppIcons.food,
  'flight' => AppIcons.flight,
  'shopping_cart' => AppIcons.shopping,
  _ => AppIcons.event,
};
