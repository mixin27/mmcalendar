import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/countdown_pins_table.dart';
import '../tables/events_v2_tables.dart';
import '../tables/people_table.dart';

part 'countdown_pins_dao.g.dart';

@DriftAccessor(tables: [CountdownPins, CalendarEvents, People])
class CountdownPinsDao extends DatabaseAccessor<AppDatabase>
    with _$CountdownPinsDaoMixin {
  CountdownPinsDao(super.db);

  static const _orphan = """
    (kind = 'event' AND CAST(ref AS INTEGER) NOT IN
      (SELECT id FROM calendar_events))
    OR (kind = 'birthday' AND CAST(ref AS INTEGER) NOT IN
      (SELECT id FROM people))""";

  Selectable<CountdownPinRow> _live() => customSelect(
    'SELECT * FROM countdown_pins WHERE NOT ($_orphan) ORDER BY id',
    readsFrom: {countdownPins, calendarEvents, people},
  ).map((row) => countdownPins.map(row.data));

  /// Every pin, oldest first, leaving out pins of deleted events and
  /// people; watching it follows those deletions too.
  Stream<List<CountdownPinRow>> watchAll() => _live().watch();

  Future<List<CountdownPinRow>> all() => _live().get();

  /// Adds a pin; pinning the same thing twice keeps the first.
  Future<void> add(String kind, String ref, {DateTime? at}) =>
      into(countdownPins).insert(
        CountdownPinsCompanion.insert(
          kind: kind,
          ref: ref,
          createdAt: at ?? DateTime.now(),
        ),
        mode: InsertMode.insertOrIgnore,
      );

  Future<void> remove(String kind, String ref) => (delete(
    countdownPins,
  )..where((p) => p.kind.equals(kind) & p.ref.equals(ref))).go();

  /// Drops pins whose event or person no longer exists.
  Future<int> pruneMissing() => customUpdate(
    'DELETE FROM countdown_pins WHERE $_orphan',
    updates: {countdownPins},
    updateKind: UpdateKind.delete,
  );
}
