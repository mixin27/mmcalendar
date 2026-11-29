import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';

/// Buddhist Lent (ဝါတွင်း, Vassa): from the Waso full moon to the
/// Thadingyut full moon. In a watat year it starts at the second Waso's full
/// moon, because the first Waso is month 0 and Waso proper is month 4.
///
/// Day 1 is the day after the Waso full moon; the last day ([length]) is
/// the Thadingyut full moon. The Waso full moon itself is day 0, when Lent
/// begins.
class BuddhistLent {
  BuddhistLent._(this.start, this.end);

  static const _waso = 4;
  static const _thadingyut = 7;
  static final Map<int, BuddhistLent?> _years = {};

  /// The Waso full moon, at midnight.
  final DateTime start;

  /// The Thadingyut full moon, at midnight.
  final DateTime end;

  /// Lent in the Western [year], or null when the calendar can't place it.
  /// Lent always falls between June and November.
  static BuddhistLent? ofYear(int year) => _years.putIfAbsent(year, () {
    DateTime? start, end;
    for (
      var day = DateTime(year, 6);
      day.isBefore(DateTime(year, 12));
      day = DateTime(day.year, day.month, day.day + 1)
    ) {
      final date = _complete(day);
      if (!date.isFullMoon) continue;
      if (date.myanmarMonth == _waso) start = day;
      if (date.myanmarMonth == _thadingyut && start != null) {
        end = day;
        break;
      }
    }
    return start == null || end == null ? null : BuddhistLent._(start, end);
  });

  /// The Lent [date] falls in, or the next one to come.
  static BuddhistLent? currentOrNext(DateTime date) {
    final day = _midnight(date);
    final thisYear = ofYear(day.year);
    if (thisYear != null && !day.isAfter(thisYear.end)) return thisYear;
    return ofYear(day.year + 1);
  }

  /// The Lent [date] falls in (the Waso full moon to the Thadingyut full
  /// moon), or null.
  static BuddhistLent? containing(DateTime date) {
    final lent = ofYear(date.year);
    return lent != null && lent.contains(date) ? lent : null;
  }

  /// Days of Lent: the day after the Waso full moon to the Thadingyut full
  /// moon.
  int get length => _daysBetween(start, end);

  bool contains(DateTime date) {
    final day = _midnight(date);
    return !day.isBefore(start) && !day.isAfter(end);
  }

  /// 0 on the Waso full moon, [length] on the Thadingyut full moon.
  int dayOf(DateTime date) => _daysBetween(start, _midnight(date));

  /// 0 to 1 through Lent, for a progress bar.
  double progressOn(DateTime date) =>
      (dayOf(date) / length).clamp(0, 1).toDouble();

  /// Days from [date] to the Thadingyut full moon.
  int daysLeftOn(DateTime date) => _daysBetween(_midnight(date), end);

  /// Every Sabbath in Lent, the two full moons included.
  late final List<DateTime> sabbaths = [
    for (var i = 0; i <= length; i++)
      if (_complete(_add(start, i)).isSabbath) _add(start, i),
  ];

  /// The full moons of Lent: Waso, Wagaung, Tawthalin and Thadingyut.
  late final List<DateTime> fullMoons = [
    for (var i = 0; i <= length; i++)
      if (_complete(_add(start, i)).isFullMoon) _add(start, i),
  ];

  /// The first Sabbath on or after [date] in Lent, or null.
  DateTime? nextSabbath(DateTime date) {
    final day = _midnight(date);
    for (final sabbath in sabbaths) {
      if (!sabbath.isBefore(day)) return sabbath;
    }
    return null;
  }

  /// Sabbaths still to come in Lent, [date] included.
  int sabbathsLeftOn(DateTime date) {
    final day = _midnight(date);
    return sabbaths.where((s) => !s.isBefore(day)).length;
  }

  /// The first full moon after [date] in Lent, or null.
  DateTime? nextFullMoon(DateTime date) {
    final day = _midnight(date);
    for (final moon in fullMoons) {
      if (moon.isAfter(day)) return moon;
    }
    return null;
  }

  static CompleteDate _complete(DateTime day) =>
      MyanmarCalendar.getCompleteDateFor(day.year, day.month, day.day);

  static DateTime _midnight(DateTime d) => DateTime(d.year, d.month, d.day);

  static DateTime _add(DateTime d, int days) =>
      DateTime(d.year, d.month, d.day + days);

  // Calendar days, safe across daylight saving changes.
  static int _daysBetween(DateTime a, DateTime b) => DateTime.utc(
    b.year,
    b.month,
    b.day,
  ).difference(DateTime.utc(a.year, a.month, a.day)).inDays;

  @override
  bool operator ==(Object other) =>
      other is BuddhistLent && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);
}
