import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:holidays/holidays.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:notes/notes.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';

/// A pin with what it counts down to.
class PinnedCountdown {
  const PinnedCountdown({
    required this.pin,
    this.date,
    this.holiday,
    this.event,
    this.birthday,
  });

  final CountdownPin pin;

  /// The next day it falls on, from today; null once a one-off event has
  /// passed, or when its source can't be found.
  final DateTime? date;
  final HolidayOccurrence? holiday;
  final CalendarEventItem? event;
  final Birthday? birthday;

  /// Days from [today] to [date]; 0 while a holiday is on.
  int? daysFrom(DateTime today) =>
      date?.difference(DateTime(today.year, today.month, today.day)).inDays;

  /// "Thingyan", "Dentist", "Ma Hla's birthday".
  String title(AppLocalizations l10n) =>
      holiday?.entry.title(l10n) ??
      event?.title ??
      birthday?.title(l10n) ??
      switch (pin.kind) {
        CountdownPinKind.holiday =>
          HolidayCatalog.byId(pin.ref)?.title(l10n) ?? pin.ref,
        _ => '',
      };
}

/// Finds when pinned holidays, events and birthdays come next.
abstract final class Countdowns {
  /// How far ahead events are looked for.
  static const eventHorizonDays = 400;

  /// [pins] with their next dates from [today], soonest first; pins with no
  /// next date come last, oldest pin first.
  ///
  /// [events] are the event occurrences by day from [today]; [people] the
  /// people kept.
  static List<PinnedCountdown> resolve({
    required List<CountdownPin> pins,
    required DateTime today,
    required Language language,
    Map<DateTime, List<CalendarEventItem>> events = const {},
    List<Person> people = const [],
  }) {
    final day = DateTime(today.year, today.month, today.day);
    final eventDays = events.keys.where((d) => !d.isBefore(day)).toList()
      ..sort();
    final peopleById = {for (final p in people) p.id: p};

    PinnedCountdown one(CountdownPin pin) {
      switch (pin.kind) {
        case CountdownPinKind.holiday:
          for (final year in [day.year, day.year + 1]) {
            final o = HolidayYears.find(pin.ref, year, language);
            if (o != null && !o.end.isBefore(day)) {
              return PinnedCountdown(
                pin: pin,
                date: o.start.isBefore(day) ? day : o.start,
                holiday: o,
              );
            }
          }
          return PinnedCountdown(pin: pin);
        case CountdownPinKind.event:
          final id = int.tryParse(pin.ref);
          for (final d in eventDays) {
            for (final e in events[d]!) {
              if (e.id == id) {
                return PinnedCountdown(pin: pin, date: d, event: e);
              }
            }
          }
          return PinnedCountdown(pin: pin);
        case CountdownPinKind.birthday:
          final b = peopleById[int.tryParse(pin.ref)]?.nextBirthday(day);
          return PinnedCountdown(pin: pin, date: b?.date, birthday: b);
      }
    }

    final all = pins.map(one).toList();
    final dated = all.where((c) => c.date != null).toList()
      ..sort((a, b) => a.date!.compareTo(b.date!));
    return [...dated, ...all.where((c) => c.date == null)];
  }

  /// [watch] with the app's registered pins, events and people; empty when
  /// there are no pins.
  static Stream<List<PinnedCountdown>> watchApp({
    required DateTime today,
    required Language language,
  }) {
    final pins = countdownPins;
    if (pins == null) return Stream.value(const []);
    return watch(
      pins: pins,
      today: today,
      language: language,
      events: GetIt.instance.isRegistered<EventMarkersPort>()
          ? GetIt.instance<EventMarkersPort>()
          : null,
      people: peopleRepository,
    );
  }

  /// [resolve] as pins, events and people change. Events are read for the
  /// next [eventHorizonDays] days.
  static Stream<List<PinnedCountdown>> watch({
    required CountdownPinsPort pins,
    required DateTime today,
    required Language language,
    EventMarkersPort? events,
    PeopleRepository? people,
  }) {
    final day = DateTime(today.year, today.month, today.day);
    late final StreamController<List<PinnedCountdown>> controller;
    final subs = <StreamSubscription<Object?>>[];
    List<CountdownPin>? latestPins;
    var latestEvents = <DateTime, List<CalendarEventItem>>{};
    var latestPeople = <Person>[];
    var eventsReady = events == null, peopleReady = people == null;

    void emit() {
      final p = latestPins;
      if (p == null || !eventsReady || !peopleReady) return;
      controller.add(
        resolve(
          pins: p,
          today: day,
          language: language,
          events: latestEvents,
          people: latestPeople,
        ),
      );
    }

    controller = StreamController<List<PinnedCountdown>>(
      onListen: () {
        subs.add(
          pins.watchPins().listen((p) {
            latestPins = p;
            emit();
          }, onError: controller.addError),
        );
        if (events != null) {
          subs.add(
            events
                .watchEventMarkers(
                  startDate: day,
                  endDate: day.add(const Duration(days: eventHorizonDays)),
                )
                .listen((e) {
                  latestEvents = e;
                  eventsReady = true;
                  emit();
                }, onError: controller.addError),
          );
        }
        if (people != null) {
          subs.add(
            people.watchAll().listen((p) {
              latestPeople = p;
              peopleReady = true;
              emit();
            }, onError: controller.addError),
          );
        }
      },
      onCancel: () async {
        for (final s in subs) {
          await s.cancel();
        }
      },
    );
    return controller.stream;
  }
}
