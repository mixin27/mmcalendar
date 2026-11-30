// Fails when a screen uses an icon library directly instead of `AppIcons`
// (packages/shared/ui_kit/lib/src/design/app_icons.dart) or, on the watch,
// `WatchIcons`. The icon set is chosen in those two files only.
//
// Run: dart run tool/check_icons.dart
import 'dart:io';

const _allowed = {
  'packages/shared/ui_kit/lib/src/design/app_icons.dart',
  'apps/myanmar_calendar_wear/lib/app/watch_icons.dart',
};

final _direct = RegExp(r'(?<![A-Za-z_])(Icons|LucideIcons|CupertinoIcons)\.');

void main() {
  final problems = <String>[];
  for (final root in ['packages', 'apps']) {
    final dir = Directory(root);
    if (!dir.existsSync()) {
      continue;
    }
    for (final entity in dir.listSync(recursive: true, followLinks: false)) {
      if (entity is! File || !entity.path.endsWith('.dart')) {
        continue;
      }
      final path = entity.path.replaceAll(r'\', '/');
      if (!path.contains('/lib/') ||
          path.endsWith('.g.dart') ||
          path.contains('/.dart_tool/') ||
          path.contains('/build/') ||
          _allowed.contains(path)) {
        continue;
      }
      final lines = entity.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (line.trimLeft().startsWith('//')) {
          continue;
        }
        final match = _direct.firstMatch(line);
        if (match != null) {
          problems.add('$path:${i + 1}: ${match.group(1)}. → use AppIcons');
        }
      }
    }
  }
  if (problems.isEmpty) {
    stdout.writeln('Icon check passed: every icon comes from AppIcons.');
    return;
  }
  stderr.writeln('Icons used directly (add them to AppIcons instead):');
  problems.forEach(stderr.writeln);
  exitCode = 1;
}
