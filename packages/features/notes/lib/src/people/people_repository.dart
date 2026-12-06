import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:integrations_database/integrations_database.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';

import '../day_notes_repository.dart';

/// Which birthdays someone keeps.
enum Celebrates {
  western,
  myanmar,
  both;

  static Celebrates parse(String name) =>
      values.firstWhere((c) => c.name == name, orElse: () => both);

  bool get keepsWestern => this != myanmar;
  bool get keepsMyanmar => this != western;
}

/// A Western or a Myanmar birthday.
enum BirthdayKind { western, myanmar }

/// Someone whose birthday the app keeps.
@immutable
class Person {
  const Person({
    required this.id,
    required this.name,
    required this.birth,
    this.afternoon = false,
    this.relation,
    this.celebrates = Celebrates.both,
    this.remind = true,
  });

  final int id;
  final String name;

  /// The Western birth date, at midnight.
  final DateTime birth;

  /// Born after noon (Rahu on a Wednesday).
  final bool afternoon;
  final String? relation;
  final Celebrates celebrates;
  final bool remind;

  BirthDetails detailsOn(DateTime today) =>
      BirthDetails.of(birth, today: today, afternoon: afternoon);

  /// The birthdays it keeps from [today]: the Western one first.
  List<Birthday> nextBirthdays(DateTime today) {
    final day = _day(today);
    return [
      if (celebrates.keepsWestern)
        Birthday(
          this,
          BirthDetails.nextWesternBirthday(birth, day),
          BirthdayKind.western,
        ),
      if (celebrates.keepsMyanmar)
        if (MyanmarRecurrence.next(birth, day) case final d?)
          Birthday(this, d, BirthdayKind.myanmar),
    ];
  }

  /// The soonest of [nextBirthdays], or null.
  Birthday? nextBirthday(DateTime today) {
    final all = nextBirthdays(today)..sort((a, b) => a.date.compareTo(b.date));
    return all.isEmpty ? null : all.first;
  }
}

/// One of a [Person]'s birthdays, on [date].
@immutable
class Birthday {
  const Birthday(this.person, this.date, this.kind);

  final Person person;
  final DateTime date;
  final BirthdayKind kind;

  /// The age they reach that day: Western years, or on a Myanmar
  /// birthday the Myanmar years since the Myanmar date of birth.
  int get turns => kind == BirthdayKind.western
      ? Age.between(person.birth, date).years
      : MyanmarRecurrence.myanmarOf(date).year -
            MyanmarRecurrence.myanmarOf(person.birth).year;

  /// "Ma Hla's birthday" or "Ma Hla's Myanmar birthday".
  String title(AppLocalizations l10n) => kind == BirthdayKind.western
      ? l10n.birthdayOf(person.name)
      : l10n.myanmarBirthdayOf(person.name);

  @override
  bool operator ==(Object other) =>
      other is Birthday &&
      other.person.id == person.id &&
      other.date == date &&
      other.kind == kind;

  @override
  int get hashCode => Object.hash(person.id, date, kind);
}

/// [years] in the interface language's digits: ages are interface text,
/// not calendar dates.
String ageText(int years, String localeName) => localeName.startsWith('my')
    ? translateNumbers('$years', language: Language.myanmar)
    : '$years';

/// A birthday reminder, for the app to schedule with the holiday reminders.
typedef BirthdayReminder = ({
  int key,
  DateTime at,
  String title,
  String body,
  String payload,
});

/// The app's [PeopleRepository], when registered.
PeopleRepository? get peopleRepository =>
    GetIt.instance.isRegistered<PeopleRepository>()
    ? GetIt.instance<PeopleRepository>()
    : null;

/// People and their birthdays, stored in the app database.
class PeopleRepository implements BirthdaysPort {
  PeopleRepository(
    this._dao, {
    DateTime Function()? clock,
    this.requestPermission,
  }) : _clock = clock ?? DateTime.now;

  final PeopleDao _dao;
  final DateTime Function() _clock;

  /// Asks for notification permission when someone is saved with
  /// reminders on; set by the app.
  final Future<bool> Function()? requestPermission;

  /// Hour of birthday reminders.
  static const reminderHour = 8;

  /// Days ahead reminders are scheduled; the app reschedules on launch.
  static const reminderHorizonDays = 60;

  /// At most this many birthday reminders at once (iOS keeps 64 in all).
  static const maxReminders = 20;

  static Person _person(PersonRow r) => Person(
    id: r.id,
    name: r.name,
    birth: DayNotesRepository.dayOf(r.birthDate),
    afternoon: r.afternoon,
    relation: r.relation,
    celebrates: Celebrates.parse(r.celebrates),
    remind: r.remind,
  );

  /// Everyone, by name.
  Stream<List<Person>> watchAll() =>
      _dao.watchAll().map((rows) => rows.map(_person).toList());

  Future<List<Person>> all() async => (await _dao.all()).map(_person).toList();

  Stream<Person?> watchOne(int id) =>
      _dao.watchOne(id).map((r) => r == null ? null : _person(r));

  PeopleCompanion _companion({
    required String name,
    required DateTime birth,
    required bool afternoon,
    String? relation,
    required Celebrates celebrates,
    required bool remind,
  }) => PeopleCompanion(
    name: Value(name.trim()),
    birthDate: Value(DayNotesRepository.keyOf(birth)),
    // Only a Wednesday has two signs.
    afternoon: Value(birth.weekday == DateTime.wednesday && afternoon),
    relation: Value(
      (relation?.trim().isEmpty ?? true) ? null : relation!.trim(),
    ),
    celebrates: Value(celebrates.name),
    remind: Value(remind),
  );

  Future<int> add({
    required String name,
    required DateTime birth,
    bool afternoon = false,
    String? relation,
    Celebrates celebrates = Celebrates.both,
    bool remind = true,
  }) async {
    final id = await _dao.add(
      _companion(
        name: name,
        birth: birth,
        afternoon: afternoon,
        relation: relation,
        celebrates: celebrates,
        remind: remind,
      ).copyWith(createdAt: Value(_clock())),
    );
    if (remind) await requestPermission?.call();
    return id;
  }

  Future<void> change(
    int id, {
    required String name,
    required DateTime birth,
    bool afternoon = false,
    String? relation,
    Celebrates celebrates = Celebrates.both,
    bool remind = true,
  }) async {
    await _dao.change(
      id,
      _companion(
        name: name,
        birth: birth,
        afternoon: afternoon,
        relation: relation,
        celebrates: celebrates,
        remind: remind,
      ),
    );
    if (remind) await requestPermission?.call();
  }

  Future<void> remove(int id) => _dao.remove(id);

  /// [people]'s birthdays from [from] to [to], both included, by day. The
  /// day of birth itself isn't a birthday.
  static Map<DateTime, List<Birthday>> birthdaysBetween(
    List<Person> people,
    DateTime from,
    DateTime to,
  ) {
    final first = _day(from), last = _day(to);
    final out = <DateTime, List<Birthday>>{};
    void add(Person p, DateTime d, BirthdayKind kind) {
      if (!d.isAfter(p.birth) || d.isBefore(first) || d.isAfter(last)) return;
      (out[d] ??= []).add(Birthday(p, d, kind));
    }

    for (final p in people) {
      if (p.celebrates.keepsWestern) {
        for (var y = first.year; y <= last.year; y++) {
          final inYear = DateTime(y, p.birth.month, p.birth.day);
          // 29 February falls on 28 February in other years.
          add(
            p,
            inYear.month == p.birth.month
                ? inYear
                : DateTime(y, p.birth.month + 1, 0),
            BirthdayKind.western,
          );
        }
      }
      if (p.celebrates.keepsMyanmar) {
        for (final d in MyanmarRecurrence.occurrences(
          p.birth,
          MyanmarRepeat.yearly,
          from: first,
          to: last,
        )) {
          add(p, d, BirthdayKind.myanmar);
        }
      }
    }
    return out;
  }

  /// Birthdays from [from] to [to], as people change.
  Stream<Map<DateTime, List<Birthday>>> watchBirthdays(
    DateTime from,
    DateTime to,
  ) => watchAll().map((people) => birthdaysBetween(people, from, to));

  @override
  Stream<List<BirthdayMark>> watchBirthdayMarks(DateTime from, DateTime to) =>
      watchBirthdays(from, to).map(
        (days) => [
          for (final day in days.keys.toList()..sort())
            for (final b in days[day]!)
              BirthdayMark(
                date: day,
                name: b.person.name,
                turns: b.turns,
                myanmar: b.kind == BirthdayKind.myanmar,
              ),
        ],
      );

  /// [date]'s birthdays, as people change.
  Stream<List<Birthday>> watchDay(DateTime date) =>
      watchBirthdays(date, date).map((m) => m[_day(date)] ?? const []);

  /// Reminders at [reminderHour] on the birthdays of people with
  /// reminders on, from [now] for [reminderHorizonDays], soonest first, at
  /// most [maxReminders]. Keys are unique per person and kind.
  static List<BirthdayReminder> planReminders(
    List<Person> people, {
    required DateTime now,
    required AppLocalizations l10n,
    required Language calendarLanguage,
  }) {
    final today = _day(now);
    final format = CalendarFormat(calendarLanguage);
    final days = birthdaysBetween(
      [
        for (final p in people)
          if (p.remind) p,
      ],
      today,
      today.add(const Duration(days: reminderHorizonDays)),
    );
    final out = <BirthdayReminder>[
      for (final MapEntry(key: day, value: birthdays) in days.entries)
        for (final b in birthdays)
          if (DateTime(day.year, day.month, day.day, reminderHour) case final at
              when at.isAfter(now))
            (
              key: b.person.id * 2 + b.kind.index,
              at: at,
              title: b.title(l10n),
              body: [
                l10n.personTurnsToday(ageText(b.turns, l10n.localeName)),
                if (b.kind == BirthdayKind.myanmar)
                  format.myanmar(MyanmarRecurrence.myanmarOf(day), '&M &P &f'),
                ?b.person.relation,
              ].join(' · '),
              payload:
                  'birthday_${b.person.id}_${DayNotesRepository.keyOf(day)}',
            ),
    ]..sort((a, b) => a.at.compareTo(b.at));
    return out.take(maxReminders).toList();
  }
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
