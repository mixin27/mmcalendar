import 'dart:async';

import 'package:calendar/src/presentation/widgets/birthday_markers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notes/notes.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));
  final day = DateTime(2026, 11, 20);
  final event = CalendarEventItem(
    id: 1,
    title: 'Dentist',
    eventDate: day,
    isAllDay: true,
    category: const CalendarEventCategory(
      name: 'Health',
      iconName: 'heart',
      colorCode: 1,
    ),
    isRecurring: false,
  );
  final person = Person(id: 3, name: 'Ko Ko', birth: DateTime(2000, 11, 20));

  test('birthdays come first on their day, with no id', () async {
    final events = StreamController<Map<DateTime, List<CalendarEventItem>>>();
    final birthdays = StreamController<Map<DateTime, List<Birthday>>>();
    final merged = withBirthdayMarkers(events.stream, birthdays.stream, l10n);
    final first = merged.first;
    events.add({
      day: [event],
    });
    birthdays.add({
      day: [Birthday(person, day, BirthdayKind.western)],
      DateTime(2026, 11, 21): [
        Birthday(person, DateTime(2026, 11, 21), BirthdayKind.myanmar),
      ],
    });
    final out = await first;
    expect(out[day]!.map((e) => e.title), ["Ko Ko's birthday", 'Dentist']);
    expect(out[day]!.first.id, isNull);
    expect(out[day]!.first.category.name, 'Birthday');
    expect(
      out[DateTime(2026, 11, 21)]!.single.title,
      "Ko Ko's Myanmar birthday",
    );
  });

  test('without people, the events as they are', () {
    final events = Stream.value(<DateTime, List<CalendarEventItem>>{});
    expect(withBirthdayMarkers(events, null, l10n), same(events));
  });
}
