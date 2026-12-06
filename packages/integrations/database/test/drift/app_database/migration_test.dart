import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integrations_database/integrations_database.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite;

void main() {
  test('manual migration from v1 to v11 preserves data, adds Studio and '
      'notes storage and keeps the Detailed grid', () async {
    final tempDir = await Directory.systemTemp.createTemp(
      'mmcalendar_migration_',
    );
    final dbFile = File(p.join(tempDir.path, 'app.sqlite'));

    try {
      _seedSchemaV1(dbFile.path);

      final migratedDb = AppDatabase(NativeDatabase(dbFile));

      // Trigger open + migration.
      await migratedDb.customSelect('SELECT 1').getSingle();

      final userVersion = await migratedDb
          .customSelect('PRAGMA user_version')
          .map((row) => row.read<int>('user_version'))
          .getSingle();
      expect(userVersion, 11);

      final hasDayNotesTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'day_notes'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasDayNotesTable, 1);

      final hasMeritTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'merit_entries'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasMeritTable, 1);

      final hasPeopleTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'people'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasPeopleTable, 1);

      final hasPinsTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'countdown_pins'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasPinsTable, 1);

      // The install never picked a grid: it keeps Detailed rather than
      // switching to the new default.
      final gridStyle = await migratedDb
          .customSelect(
            "SELECT value FROM app_settings WHERE key = 'calendar_grid_style'",
          )
          .map((row) => row.read<String>('value'))
          .getSingle();
      expect(gridStyle, 'detailed');

      final calendarCount = await migratedDb
          .customSelect('SELECT COUNT(*) AS c FROM calendar_settings')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(calendarCount, 1);

      final hasLegacyUserEventsTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'user_events'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasLegacyUserEventsTable, 0);

      final hasNewTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'recurring_event_exceptions'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasNewTable, 1);

      final hasCalendarEventsTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'calendar_events'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasCalendarEventsTable, 1);

      final hasEventRemindersTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'event_reminders'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasEventRemindersTable, 1);

      final hasEventRecurrenceRulesTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'event_recurrence_rules'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasEventRecurrenceRulesTable, 1);

      final hasCalendarStudioProjectsTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'calendar_studio_projects'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasCalendarStudioProjectsTable, 1);

      final hasCalendarStudioTemplatesTable = await migratedDb
          .customSelect('''
            SELECT COUNT(*) AS c
            FROM sqlite_master
            WHERE type = 'table' AND name = 'calendar_studio_templates'
            ''')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(hasCalendarStudioTemplatesTable, 1);

      final normalizedEventsCount = await migratedDb
          .customSelect('SELECT COUNT(*) AS c FROM calendar_events')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(normalizedEventsCount, 1);

      final normalizedRecurrenceCount = await migratedDb
          .customSelect('SELECT COUNT(*) AS c FROM event_recurrence_rules')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(normalizedRecurrenceCount, 1);

      final normalizedReminderCount = await migratedDb
          .customSelect('SELECT COUNT(*) AS c FROM event_reminders')
          .map((row) => row.read<int>('c'))
          .getSingle();
      expect(normalizedReminderCount, 2);

      final migratedEventStatus = await migratedDb
          .customSelect(
            'SELECT status FROM calendar_events WHERE legacy_event_id = 1',
          )
          .map((row) => row.read<String>('status'))
          .getSingle();
      expect(migratedEventStatus, 'pending');

      final migratedRecurrenceType = await migratedDb
          .customSelect('''
              SELECT recurrence_type
              FROM event_recurrence_rules
              WHERE event_id = 1
              ''')
          .map((row) => row.read<String>('recurrence_type'))
          .getSingle();
      expect(migratedRecurrenceType, 'weekly');

      await migratedDb.close();
    } finally {
      if (await dbFile.exists()) {
        await dbFile.delete();
      }
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    }
  });
}

void _seedSchemaV1(String path) {
  final db = sqlite.sqlite3.open(path);

  try {
    for (final statement in _schemaV1Sql) {
      db.execute(statement);
    }

    db.execute(
      "INSERT INTO calendar_settings (default_language) VALUES ('my')",
    );
    db.execute('''
      INSERT INTO user_events (
        id,
        title,
        description,
        event_date,
        event_time,
        is_all_day,
        category,
        recurrence_type,
        recurrence_interval,
        recurrence_days,
        recurrence_end_date,
        recurrence_count,
        has_notification,
        notification_times,
        is_completed,
        completed_at,
        priority
      ) VALUES (
        1,
        'Water Festival',
        'Thingyan Event',
        1704067200,
        1704070800,
        1,
        'personal',
        'weekly',
        2,
        '[1,3,5]',
        1706659200,
        10,
        1,
        '[60,1440]',
        0,
        NULL,
        2
      )
      ''');

    db.execute('PRAGMA user_version = 1');
  } finally {
    db.close();
  }
}

const _schemaV1Sql = <String>[
  '''
  CREATE TABLE calendar_settings (
    id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    sasana_year_type INTEGER NOT NULL DEFAULT 0,
    calendar_type INTEGER NOT NULL DEFAULT 0,
    gregorian_start INTEGER NOT NULL DEFAULT 2361222,
    timezone_offset REAL NOT NULL DEFAULT 6.5,
    default_language TEXT NOT NULL DEFAULT 'en',
    created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)),
    updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
  )
  ''',
  '''
  CREATE TABLE app_settings (
    id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    key TEXT NOT NULL UNIQUE,
    value TEXT NOT NULL,
    created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)),
    updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
  )
  ''',
  '''
  CREATE TABLE custom_holidays (
    id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    date INTEGER NOT NULL,
    type TEXT NOT NULL,
    description TEXT,
    is_recurring INTEGER NOT NULL DEFAULT 0 CHECK ("is_recurring" IN (0, 1)),
    created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)),
    updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
  )
  ''',
  '''
  CREATE TABLE user_events (
    id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL CHECK (length(title) BETWEEN 1 AND 200),
    description TEXT,
    event_date INTEGER NOT NULL,
    event_time INTEGER,
    is_all_day INTEGER NOT NULL DEFAULT 1 CHECK ("is_all_day" IN (0, 1)),
    category TEXT NOT NULL,
    category_id INTEGER,
    color_code INTEGER,
    recurrence_type TEXT,
    recurrence_interval INTEGER,
    recurrence_days TEXT,
    recurrence_end_date INTEGER,
    recurrence_count INTEGER,
    has_notification INTEGER NOT NULL DEFAULT 0 CHECK ("has_notification" IN (0, 1)),
    notification_times TEXT,
    location TEXT,
    is_completed INTEGER NOT NULL DEFAULT 0 CHECK ("is_completed" IN (0, 1)),
    completed_at INTEGER,
    priority INTEGER NOT NULL DEFAULT 0,
    tags TEXT,
    created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)),
    updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
  )
  ''',
  '''
  CREATE TABLE event_categories (
    id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    icon_name TEXT NOT NULL,
    color_code INTEGER NOT NULL,
    is_default INTEGER NOT NULL DEFAULT 0 CHECK ("is_default" IN (0, 1)),
    sort_order INTEGER NOT NULL,
    created_at INTEGER NOT NULL
  )
  ''',
];
