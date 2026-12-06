import 'package:get_it/get_it.dart';

/// One birthday in a range, as the widgets and watches show it.
class BirthdayMark {
  const BirthdayMark({
    required this.date,
    required this.name,
    required this.turns,
    this.myanmar = false,
  });

  /// The day it falls on, at midnight.
  final DateTime date;
  final String name;

  /// The age reached that day.
  final int turns;

  /// A Myanmar-date birthday rather than the Western one.
  final bool myanmar;

  @override
  bool operator ==(Object other) =>
      other is BirthdayMark &&
      other.date == date &&
      other.name == name &&
      other.turns == turns &&
      other.myanmar == myanmar;

  @override
  int get hashCode => Object.hash(date, name, turns, myanmar);
}

/// Birthdays of the people the app keeps, for the widgets and watches,
/// which may not depend on the feature that stores them.
abstract interface class BirthdaysPort {
  /// Birthdays from [from] to [to] (both included), soonest first, as
  /// people change.
  Stream<List<BirthdayMark>> watchBirthdayMarks(DateTime from, DateTime to);
}

/// The app's [BirthdaysPort], when registered.
BirthdaysPort? get birthdaysPort => GetIt.instance.isRegistered<BirthdaysPort>()
    ? GetIt.instance<BirthdaysPort>()
    : null;
