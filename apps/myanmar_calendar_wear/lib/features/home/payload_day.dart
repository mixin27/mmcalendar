import 'package:myanmar_calendar_wear/features/home/coming_up_page.dart';

/// A birthday line from the payload: "Ma Hla's birthday", "Turns 30".
typedef BirthdayLine = ({String name, String age});

/// What the slim payload adds to a day beyond the calendar: the Buddhist
/// Lent line, sunrise and sunset in the watch's city, and birthdays the
/// phone sent.
class PayloadDay {
  const PayloadDay({this.lent, this.sun, this.birthdays = const []});

  /// [date]'s entry in [payload], or an empty day.
  factory PayloadDay.of(Map<String, Object?>? payload, DateTime date) {
    final key = _key(date);
    for (final raw in (payload?['days'] as List?) ?? const <Object?>[]) {
      if (raw is! Map || raw['d'] != key) continue;
      return PayloadDay(
        lent: raw['lt'] as String?,
        sun: raw['sun'] as String?,
        birthdays: _birthdays(raw),
      );
    }
    return const PayloadDay();
  }

  /// "Lent day 45 of 89", only during Buddhist Lent.
  final String? lent;

  /// "Sunrise 6:37 · Sunset 5:51", once there is a city.
  final String? sun;
  final List<BirthdayLine> birthdays;

  /// Birthdays from [today] on, as Coming up items (`birthday`).
  static List<UpcomingItem> upcomingBirthdays(
    Map<String, Object?>? payload,
    DateTime today,
  ) => [
    for (final raw in (payload?['days'] as List?) ?? const <Object?>[])
      if (raw is Map)
        if (DateTime.tryParse('${raw['d']}') case final DateTime date
            when !date.isBefore(today))
          for (final b in _birthdays(raw))
            (date: date, kind: 'birthday', name: b.name),
  ];

  static List<BirthdayLine> _birthdays(Map<Object?, Object?> day) => [
    for (final b in (day['bd'] as List?) ?? const <Object?>[])
      if (b is Map) (name: '${b['n']}', age: '${b['a'] ?? ''}'),
  ];

  static String _key(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
