import 'package:drift/drift.dart';

/// Something the user counts down to on Home and in the Countdown widget: a
/// holiday, an event or someone's birthday.
@DataClassName('CountdownPinRow')
class CountdownPins extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// `holiday`, `event` or `birthday`.
  TextColumn get kind => text()();

  /// The holiday's catalog id, or the event's or person's id as text.
  TextColumn get ref => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {kind, ref},
  ];
}
