import 'package:flutter_test/flutter_test.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';

void main() {
  test('Lent runs from the Waso full moon to the Thadingyut full moon', () {
    final lent = BuddhistLent.ofYear(2024)!;
    expect(lent.start, DateTime(2024, 7, 20));
    expect(lent.end, DateTime(2024, 10, 17));
    expect(lent.length, 89);
    for (final day in [lent.start, lent.end]) {
      expect(
        MyanmarCalendar.getCompleteDateFor(
          day.year,
          day.month,
          day.day,
        ).isFullMoon,
        isTrue,
      );
    }
  });

  test('a watat year starts at the second Waso', () {
    final lent = BuddhistLent.ofYear(2023)!;
    expect(lent.start, DateTime(2023, 8, 1));
    final start = MyanmarCalendar.getCompleteDateFor(2023, 8, 1);
    expect(start.isWatatYear, isTrue);
    expect(start.myanmarMonth, 4); // Waso proper, not First Waso (0).
  });

  test('day count, progress and what is left', () {
    final lent = BuddhistLent.ofYear(2026)!;
    expect(lent.dayOf(lent.start), 0);
    expect(lent.dayOf(DateTime(2026, 7, 30, 18)), 1);
    expect(lent.dayOf(lent.end), lent.length);
    expect(lent.progressOn(lent.end), 1);
    expect(lent.daysLeftOn(lent.end), 0);
    expect(lent.fullMoons, hasLength(4));
    expect(lent.sabbaths.first, lent.start);
    expect(lent.sabbaths.last, lent.end);
    expect(lent.sabbathsLeftOn(lent.start), lent.sabbaths.length);
    expect(lent.sabbathsLeftOn(lent.end), 1);
    expect(lent.nextFullMoon(lent.start), lent.fullMoons[1]);
    expect(lent.nextFullMoon(lent.end), isNull);
  });

  test('containing and currentOrNext', () {
    final lent = BuddhistLent.ofYear(2026)!;
    expect(BuddhistLent.containing(DateTime(2026, 9, 1)), lent);
    expect(BuddhistLent.containing(DateTime(2026, 7, 28)), isNull);
    expect(BuddhistLent.containing(DateTime(2026, 10, 27)), isNull);
    expect(BuddhistLent.currentOrNext(DateTime(2026, 3, 1)), lent);
    expect(BuddhistLent.currentOrNext(DateTime(2026, 10, 26)), lent);
    expect(
      BuddhistLent.currentOrNext(DateTime(2026, 11, 29)),
      BuddhistLent.ofYear(2027),
    );
  });
}
