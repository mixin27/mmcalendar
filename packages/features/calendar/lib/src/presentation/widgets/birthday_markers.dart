import 'dart:async';

import 'package:notes/notes.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';

/// [events] with [birthdays] added to their days as all-day items without
/// an id, so the grid marks them; tapping one opens the day. Without
/// birthdays (or strings), [events] as they are.
Stream<Map<DateTime, List<CalendarEventItem>>> withBirthdayMarkers(
  Stream<Map<DateTime, List<CalendarEventItem>>> events,
  Stream<Map<DateTime, List<Birthday>>>? birthdays,
  AppLocalizations? l10n,
) {
  if (birthdays == null || l10n == null) return events;
  final category = CalendarEventCategory(
    name: l10n.birthday,
    iconName: 'cake',
    colorCode: birthdayColor.toARGB32(),
  );
  Map<DateTime, List<CalendarEventItem>> merge(
    Map<DateTime, List<CalendarEventItem>> e,
    Map<DateTime, List<Birthday>> b,
  ) {
    final out = {
      for (final entry in e.entries) entry.key: [...entry.value],
    };
    for (final MapEntry(key: day, value: list) in b.entries) {
      (out[day] ??= []).insertAll(0, [
        for (final birthday in list)
          CalendarEventItem(
            title: birthday.title(l10n),
            eventDate: day,
            isAllDay: true,
            category: category,
            isRecurring: true,
          ),
      ]);
    }
    return out;
  }

  // Each listener follows both streams and gets every change.
  return Stream.multi((controller) {
    Map<DateTime, List<CalendarEventItem>>? e;
    Map<DateTime, List<Birthday>>? b;
    void emit() {
      if (e != null && b != null) controller.add(merge(e!, b!));
    }

    final subscriptions = [
      events.listen((v) {
        e = v;
        emit();
      }, onError: controller.addError),
      birthdays.listen((v) {
        b = v;
        emit();
      }, onError: controller.addError),
    ];
    controller.onCancel = () async {
      for (final s in subscriptions) {
        await s.cancel();
      }
    };
  }, isBroadcast: true);
}
