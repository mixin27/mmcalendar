import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integrations_database/integrations_database.dart';
import 'package:mmcalendar/presentation/pages/backup_page.dart';
import 'package:mmcalendar/services/auto_backup.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

void main() {
  late AppDatabase db;
  final saved = <String, Uint8List>{};
  Uint8List? toPick;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    saved.clear();
    await db
        .into(db.calendarEvents)
        .insert(
          CalendarEventsCompanion.insert(
            title: 'Dentist',
            eventDate: DateTime(2026, 11, 20),
            createdAt: DateTime(2026, 11, 1),
            updatedAt: DateTime(2026, 11, 1),
          ),
        );
  });
  tearDown(() => db.close());

  Future<void> pump(WidgetTester tester, {AutoBackup? auto}) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(390, 1200);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.build(
          style: AppStyle.clear,
          colorScheme: AppColorSchemes.modernLight,
        ),
        builder: (context, child) =>
            CalendarLanguageScope(language: Language.english, child: child!),
        home: BackupPage(
          database: db,
          today: DateTime(2026, 11, 5),
          saveFile: (bytes, name, _) async => saved[name] = bytes,
          pickFile: (_) async => toPick,
          autoBackup: auto,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapAndWait(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    // The work runs on the database; the spinner never settles meanwhile.
    for (var i = 0; i < 15; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  testWidgets('back up, lose an event, restore it', (tester) async {
    await pump(tester);
    await tapAndWait(tester, find.byKey(const ValueKey('backup-now')));
    final backup = saved['myanmar-calendar-2026-11-05.mmcbackup'];
    expect(backup, isNotNull);

    await tester.runAsync(() => db.delete(db.calendarEvents).go());
    toPick = backup;
    await tapAndWait(tester, find.byKey(const ValueKey('backup-restore')));
    expect(find.text('Restore backup'), findsOneWidget);
    await tapAndWait(tester, find.byKey(const ValueKey('backup-merge')));
    expect(find.text('Backup restored'), findsOneWidget);
    final events = await tester.runAsync(
      () => db.select(db.calendarEvents).get(),
    );
    expect(events!.single.title, 'Dentist');
  });

  testWidgets('events export as an .ics file', (tester) async {
    await pump(tester);
    await tapAndWait(tester, find.byKey(const ValueKey('backup-ics')));
    final ics = utf8.decode(saved['myanmar-calendar-events-2026-11-05.ics']!);
    expect(ics, contains('SUMMARY:Dentist'));
  });

  testWidgets('events come in from another calendar', (tester) async {
    await pump(tester);
    toPick = Uint8List.fromList(
      utf8.encode(
        'BEGIN:VCALENDAR\r\nBEGIN:VEVENT\r\nDTSTART;VALUE=DATE:20261212\r\n'
        'SUMMARY:Wedding\r\nEND:VEVENT\r\nEND:VCALENDAR\r\n',
      ),
    );
    await tapAndWait(tester, find.byKey(const ValueKey('backup-ics-import')));
    expect(find.text('Import 1 event?'), findsOneWidget);
    await tapAndWait(tester, find.text('Import'));
    expect(find.text('Imported 1 event'), findsOneWidget);
    final events = await tester.runAsync(
      () => db.select(db.calendarEvents).get(),
    );
    expect(events!.map((e) => e.title), containsAll(['Dentist', 'Wedding']));
  });

  testWidgets('another file says it is not a backup', (tester) async {
    await pump(tester);
    toPick = Uint8List.fromList(utf8.encode('hello'));
    await tapAndWait(tester, find.byKey(const ValueKey('backup-restore')));
    expect(
      find.text("This file isn't a Myanmar Calendar backup."),
      findsOneWidget,
    );
  });

  testWidgets('without automatic backups (the web) it says to download', (
    tester,
  ) async {
    await pump(tester);
    expect(find.byKey(const ValueKey('auto-backup-web')), findsOneWidget);
    expect(find.byKey(const ValueKey('auto-backup-switch')), findsNothing);
  });

  testWidgets('automatic backups: on, first backup, restore from one', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final folder = _MemoryFolder();
    final auto = AutoBackup(
      preferences: (await tester.runAsync(SharedPreferences.getInstance))!,
      folder: folder,
      export: () => AutoBackup.exportApp(db),
      clock: () => DateTime(2026, 11, 5, 9, 30),
    );
    await pump(tester, auto: auto);
    expect(find.byKey(const ValueKey('auto-backup-folder')), findsNothing);

    await tapAndWait(tester, find.byKey(const ValueKey('auto-backup-switch')));
    expect(folder.files.keys, [
      'myanmar-calendar-auto-2026-11-05-0930.mmcbackup',
    ]);
    await tester.pumpAndSettle();
    expect(find.text('Backups'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('auto-backup-last')),
        matching: find.textContaining('5 Nov 2026'),
      ),
      findsOneWidget,
    );

    await tester.runAsync(() => db.delete(db.calendarEvents).go());
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('auto-backup-restore')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tapAndWait(tester, find.byKey(const ValueKey('auto-backup-restore')));
    await tester.pumpAndSettle();
    await tapAndWait(
      tester,
      find.byKey(
        const ValueKey(
          'auto-backup-myanmar-calendar-auto-2026-11-05-0930.mmcbackup',
        ),
      ),
    );
    await tapAndWait(tester, find.byKey(const ValueKey('backup-merge')));
    final titles = await tester.runAsync(
      () async =>
          (await db.select(db.calendarEvents).get()).map((e) => e.title),
    );
    expect(titles, ['Dentist']);
  });
}

class _MemoryFolder implements BackupFolder {
  final files = <String, Uint8List>{};

  @override
  Future<({String id, String name})?> pick() async =>
      (id: 'tree://backups', name: 'Backups');

  @override
  Future<String?> name(String id) async => 'Backups';

  @override
  Future<List<BackupFolderFile>> list(String id) async => [
    for (final n in files.keys) BackupFolderFile(n, DateTime(2026)),
  ];

  @override
  Future<void> write(String id, String name, Uint8List bytes) async =>
      files[name] = bytes;

  @override
  Future<Uint8List> read(String id, String name) async => files[name]!;

  @override
  Future<void> delete(String id, String name) async => files.remove(name);
}
