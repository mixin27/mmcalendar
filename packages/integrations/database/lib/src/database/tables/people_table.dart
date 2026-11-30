import 'package:drift/drift.dart';

/// Someone whose birthday the app keeps (Views › People).
@DataClassName('PersonRow')
class People extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();

  /// The Western birth date as `yyyy-MM-dd`.
  TextColumn get birthDate => text()();

  /// Born after noon: on a Wednesday that's Rahu rather than Mercury.
  BoolColumn get afternoon => boolean().withDefault(const Constant(false))();

  /// Free text: mother, friend, colleague…
  TextColumn get relation => text().nullable()();

  /// Which birthday is kept: `western`, `myanmar` or `both`.
  TextColumn get celebrates => text().withDefault(const Constant('both'))();

  /// A reminder on the morning of each kept birthday.
  BoolColumn get remind => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
}
