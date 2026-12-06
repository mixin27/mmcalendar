import 'dart:ui' show Locale;

import 'package:holidays/holidays.dart';
import 'package:intl/intl.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart' show MoonPhaseState;

import 'widget_strings.dart';

/// A countdown pin as the widgets show it.
class WidgetPin {
  const WidgetPin({
    required this.id,
    required this.date,
    required this.kind,
    required this.title,
  });

  /// Stable across app runs (`holiday:thingyan`, `event:12`).
  final String id;

  /// The next day it falls on.
  final DateTime date;

  /// `holiday`, `event` or `birthday`.
  final String kind;
  final String title;

  Map<String, Object?> toJson() => {
    'id': id,
    'd': WidgetPayloadBuilder._key(date),
    'k': kind,
    'n': title,
  };

  static WidgetPin? fromJson(Map<String, Object?> json) {
    final date = DateTime.tryParse(json['d'] as String? ?? '');
    if (date == null) return null;
    return WidgetPin(
      id: json['id'] as String? ?? '',
      date: date,
      kind: json['k'] as String? ?? '',
      title: json['n'] as String? ?? '',
    );
  }
}

/// A birthday as the widgets and watches show it. [toJson] is also what
/// the phone sends a Wear OS watch (`d`, `n`, `a`, `m`), so the watch can
/// title it in its own language.
class WidgetBirthday {
  const WidgetBirthday({
    required this.date,
    required this.name,
    required this.turns,
    this.myanmar = false,
  });

  factory WidgetBirthday.fromMark(BirthdayMark mark) => WidgetBirthday(
    date: mark.date,
    name: mark.name,
    turns: mark.turns,
    myanmar: mark.myanmar,
  );

  final DateTime date;
  final String name;

  /// The age reached that day.
  final int turns;

  /// A Myanmar-date birthday.
  final bool myanmar;

  Map<String, Object?> toJson() => {
    'd': WidgetPayloadBuilder._key(date),
    'n': name,
    'a': turns,
    if (myanmar) 'm': true,
  };

  static WidgetBirthday? fromJson(Map<String, Object?> json) {
    final date = DateTime.tryParse(json['d'] as String? ?? '');
    final name = json['n'] as String?;
    if (date == null || name == null) return null;
    return WidgetBirthday(
      date: DateTime(date.year, date.month, date.day),
      name: name,
      turns: (json['a'] as num?)?.toInt() ?? 0,
      myanmar: json['m'] == true,
    );
  }
}

/// One event as the widgets show it.
class WidgetAgendaEvent {
  const WidgetAgendaEvent({
    required this.id,
    required this.date,
    required this.title,
    required this.color,
    this.time,
    this.done = false,
    this.recurring = false,
  });

  final int? id;
  final DateTime date;
  final String title;
  final int color;

  /// Start time, or null for all-day events.
  final DateTime? time;
  final bool done;

  /// A repeating event's occurrence: ticking it done completes that day only.
  final bool recurring;

  WidgetAgendaEvent copyWith({bool? done}) => WidgetAgendaEvent(
    id: id,
    date: date,
    title: title,
    color: color,
    time: time,
    done: done ?? this.done,
    recurring: recurring,
  );

  factory WidgetAgendaEvent.fromItem(CalendarEventItem item, DateTime day) =>
      WidgetAgendaEvent(
        id: item.id,
        date: day,
        title: item.title,
        color: item.effectiveColor,
        time: item.isAllDay ? null : item.eventTime,
        done: item.isCompleted,
        recurring: item.isRecurring,
      );
}

/// Builds `widget_data_v2`: everything the native widgets draw, so they
/// never compute calendar data or hard-code text.
///
/// Shape (keys kept short; the payload is read on every widget refresh):
/// - `v`, `lang`, `gen`, `start`: version, calendar language, build time,
///   first day.
/// - `s`: labels and calendar words ([WidgetStrings]).
/// - `days`: one entry per day from `start`: `d` date, `wd` weekday (Sunday
///   0), `my` Myanmar date, `lu` short lunar label, `ln` lunar day, `ph`
///   moon phase (0 waxing, 1 full, 2 waning, 3 new), `il` illumination, `wx`
///   waxing, `hol` holidays, `sab` (1 Sabbath, 2 Sabbath eve), `good` /
///   `avoid` astrological days (`info` is always empty), and only when
///   they apply: `lt` the Buddhist Lent line, `sun` sunrise and sunset in
///   the picked city, `bd` birthdays (`n` "Ma Hla's birthday", `a`
///   "Turns 30").
/// - `months`: `yyyy-MM` → `title`, `sub` (Myanmar months and year), and 42
///   Sunday-first `cells` (`d`, `in`, `ln`, `ph`, `hol`, `sab`). There is no
///   "today" flag: widgets compare with their own date.
/// - `upcoming`: next holidays, Sabbath days, full and new moons (`d`, `k`,
///   `n`), oldest first.
/// - `thingyan`: the next Thingyan's first day and name.
/// - `events`: the next two weeks (`d`, `t`, `ti`, `c`, `id`, `done`, and
///   `rec` for a repeating event's occurrence).
/// - `year`: Myanmar year `n`, `start`, `end` (exclusive), current `month`.
/// - `notes`: day notes' previews (`d`, `t`) over the events' fortnight.
/// - `pins`: countdown pins still to come (`id`, `d`, `k` holiday, event or
///   birthday, `n`), soonest first.
/// - `styles`, `prefs`: passed through.
///
/// With [Language.shan] and `preferShanYear` (Settings › Prefer Shan Year)
/// every year shown is the Shan year, and the Year widget runs from one Shan
/// New Year to the next.
abstract final class WidgetPayloadBuilder {
  static const version = 2;
  static const horizonDays = 180;

  /// Days in the watch's slim payload. The watch rewrites it on launch and
  /// daily, so three months is plenty to outlast a missed refresh.
  static const slimDays = 90;

  static Map<String, Object?> build({
    required DateTime today,
    required Language language,
    List<WidgetAgendaEvent> events = const [],
    Map<String, Object> styles = const {},
    Map<String, Object?> prefs = const {},
    bool preferShanYear = true,
    bool englishWesternDates = false,
    DateTime? generatedAt,
    int days = horizonDays,
    Map<DateTime, String> notes = const {},
    List<WidgetPin> pins = const [],
    SkyCity? city,
    List<WidgetBirthday> birthdays = const [],
  }) {
    final start = DateTime(today.year, today.month, today.day);
    final format = CalendarFormat(
      language,
      englishWesternDates: englishWesternDates,
    );
    final shanYear = showsShanYear(language, preferShanYear: preferShanYear);

    return {
      ...buildSlim(
        today: today,
        language: language,
        englishWesternDates: englishWesternDates,
        generatedAt: generatedAt,
        days: days,
        city: city,
        birthdays: birthdays,
      ),
      'months': {
        for (var offset = -1; offset <= 5; offset++)
          _monthKey(DateTime(start.year, start.month + offset)): _month(
            DateTime(start.year, start.month + offset),
            language,
            format,
            shanYear: shanYear,
          ),
      },
      'thingyan': _thingyan(start, language),
      'events': [
        for (final event in events.take(40))
          {
            'd': _key(event.date),
            't': event.time == null
                ? null
                : DateFormat('HH:mm').format(event.time!),
            'ti': event.title,
            'c': event.color,
            'id': event.id,
            'done': event.done,
            'rec': event.recurring,
          },
      ],
      // Day notes' previews, earliest first.
      'notes': [
        for (final day in (notes.keys.toList()..sort()))
          {'d': _key(day), 't': notes[day]},
      ],
      'pins': [
        for (final pin
            in pins.where((p) => !p.date.isBefore(start)).toList()
              ..sort((a, b) => a.date.compareTo(b.date)))
          pin.toJson(),
      ],
      'year': _year(start, language, format, shanYear: shanYear),
      'styles': styles,
      'prefs': prefs,
    };
  }

  /// The watch's slim payload: `v`, `lang`, `gen`, `start`, `s`, `days` and
  /// `upcoming`, exactly as [build] makes them. The Wear OS Tile and
  /// complications read it; it leaves out the month grids, year, events,
  /// notes and styles that only phone widgets draw.
  static Map<String, Object?> buildSlim({
    required DateTime today,
    required Language language,
    bool englishWesternDates = false,
    DateTime? generatedAt,
    int days = slimDays,
    SkyCity? city,
    List<WidgetBirthday> birthdays = const [],
  }) {
    final start = DateTime(today.year, today.month, today.day);
    final format = CalendarFormat(
      language,
      englishWesternDates: englishWesternDates,
    );
    String t(String key) => TranslationService.translateTo(key, language);
    final byDay = <String, List<WidgetBirthday>>{};
    for (final b in birthdays) {
      (byDay[_key(b.date)] ??= []).add(b);
    }

    return {
      'v': version,
      'lang': language.code,
      'gen': (generatedAt ?? DateTime.now()).toIso8601String(),
      'start': _key(start),
      's': WidgetStrings.forLanguage(
        language,
        englishWesternDates: englishWesternDates,
      ),
      'days': [
        for (var i = 0; i < days; i++)
          _day(
            DateTime(start.year, start.month, start.day + i),
            language,
            format,
            t,
            city,
            byDay,
          ),
      ],
      'upcoming': _upcoming(start, language, t),
    };
  }

  static Map<String, Object?> _day(
    DateTime date,
    Language language,
    CalendarFormat format,
    String Function(String) t,
    SkyCity? city,
    Map<String, List<WidgetBirthday>> birthdays,
  ) {
    final mdt = MyanmarCalendar.fromWestern(date.year, date.month, date.day);
    final moon = MoonPhaseState.evening(date);
    final good = <String>[], avoid = <String>[];
    for (final name in [
      ...mdt.astrologicalDays,
      if (mdt.isYatyaza) mdt.yatyaza,
      if (mdt.hasPyathada) mdt.pyathada,
    ]) {
      // Good and avoid follow the app's one rule (GoodDays), as day details
      // and the grid do.
      (GoodDays.tone(name) == AstroTone.good ? good : avoid).add(t(name));
    }
    return {
      'd': _key(date),
      'wd': date.weekday % 7,
      'my': mdt.formatMyanmar('&M &P &f', language),
      'lu': mdt.formatMyanmar('&P &f', language),
      'ln': format.number(mdt.fortnightDay),
      'ph': mdt.moonPhase,
      'il': double.parse(moon.illumination.toStringAsFixed(3)),
      'wx': moon.isWaxing,
      'hol': [for (final h in mdt.allHolidays) t(h)],
      'sab': mdt.isSabbath ? 1 : (mdt.isSabbathEve ? 2 : 0),
      'good': good,
      'avoid': avoid,
      // Kept, empty, for widget builds that still read it.
      'info': const <String>[],
      // Buddhist Lent, only on days inside it.
      'lt': ?_lentLine(date, language, format),
      // Sunrise and sunset, once a city is picked in Settings › Location.
      'sun': ?_sunLine(date, city, language, format),
      // Birthdays of the people the app keeps.
      if (birthdays[_key(date)] case final list? when list.isNotEmpty)
        'bd': [for (final b in list) _birthday(b, language, format)],
    };
  }

  /// `n` "Ma Hla's birthday" and `a` "Turns 30", in [language]'s words.
  static Map<String, String> _birthday(
    WidgetBirthday b,
    Language language,
    CalendarFormat format,
  ) {
    final l10n = _l10n(language);
    return {
      'n': b.myanmar ? l10n.myanmarBirthdayOf(b.name) : l10n.birthdayOf(b.name),
      'a': l10n.personTurns(format.number(b.turns)),
    };
  }

  /// "Sunrise 6:37 · Sunset 5:51" in [city], else null.
  static String? _sunLine(
    DateTime date,
    SkyCity? city,
    Language language,
    CalendarFormat format,
  ) {
    if (city == null) return null;
    final sky = SkyTimes.on(date, city);
    if (sky.sunrise == null || sky.sunset == null) return null;
    return (WidgetStrings.forLanguage(language)['sunTimes']! as String)
        .replaceAll('{rise}', format.clock(sky.sunrise!))
        .replaceAll('{set}', format.clock(sky.sunset!));
  }

  /// "Lent day 45 of 89" on a day of Buddhist Lent, else null.
  static String? _lentLine(
    DateTime date,
    Language language,
    CalendarFormat format,
  ) {
    final lent = BuddhistLent.containing(date);
    if (lent == null) return null;
    final s = WidgetStrings.forLanguage(language);
    final day = lent.dayOf(date);
    if (day == 0) return s['lentBegins']! as String;
    if (day == lent.length) return s['lentEnds']! as String;
    return (s['lentDay']! as String)
        .replaceAll('{day}', format.number(day))
        .replaceAll('{total}', format.number(lent.length));
  }

  static Map<String, Object?> _month(
    DateTime month,
    Language language,
    CalendarFormat format, {
    required bool shanYear,
  }) {
    final first = DateTime(month.year, month.month);
    final last = DateTime(month.year, month.month + 1, 0);
    final gridStart = first.subtract(Duration(days: first.weekday % 7));
    final firstMy = MyanmarCalendar.fromWestern(first.year, first.month, 1);
    final lastMy = MyanmarCalendar.fromWestern(last.year, last.month, last.day);
    final months = {
      firstMy.formatMyanmar('&M', language),
      lastMy.formatMyanmar('&M', language),
    };
    return {
      'title': format.monthYear(first),
      'sub':
          '${months.join(' – ')} · ${_yearLabel(lastMy, language, shanYear)}',
      'cells': [
        for (var i = 0; i < 42; i++)
          () {
            final date = DateTime(
              gridStart.year,
              gridStart.month,
              gridStart.day + i,
            );
            final mdt = MyanmarCalendar.fromWestern(
              date.year,
              date.month,
              date.day,
            );
            return {
              'd': date.day,
              'in': date.month == month.month,
              'ln': format.number(mdt.fortnightDay),
              'ph': mdt.moonPhase,
              'hol': mdt.allHolidays.isNotEmpty,
              'sab': mdt.isSabbath,
            };
          }(),
      ],
    };
  }

  static List<Map<String, Object?>> _upcoming(
    DateTime start,
    Language language,
    String Function(String) t,
  ) {
    final l10n = _l10n(language);
    final items = <Map<String, Object?>>[
      // Holidays as whole runs (Thadingyut 25–27), titled from the catalog.
      for (final o in HolidayYears.between(
        start,
        DateTime(start.year, start.month, start.day + 119),
        language,
      ))
        if (o.entry.kind != HolidayKind.anniversary)
          {
            'd': _key(o.start.isBefore(start) ? start : o.start),
            'k': 'holiday',
            'n': o.entry.title(l10n),
          },
    ];
    for (var i = 0; i < 120; i++) {
      final date = DateTime(start.year, start.month, start.day + i);
      final mdt = MyanmarCalendar.fromWestern(date.year, date.month, date.day);
      if (mdt.isFullMoon) {
        items.add({
          'd': _key(date),
          'k': 'fullMoon',
          'n': TranslationService.getMoonPhaseName(1, language),
        });
      } else if (mdt.isNewMoon) {
        items.add({
          'd': _key(date),
          'k': 'newMoon',
          'n': TranslationService.getMoonPhaseName(3, language),
        });
      }
      if (mdt.isSabbath) {
        items.add({'d': _key(date), 'k': 'sabbath', 'n': t('Sabbath')});
      }
    }
    // Stable: on the same day holidays stay before the moon and Sabbath.
    final order = {for (final (i, item) in items.indexed) item: i};
    items.sort((a, b) {
      final byDate = (a['d'] as String).compareTo(b['d'] as String);
      return byDate != 0 ? byDate : order[a]!.compareTo(order[b]!);
    });
    return items.take(16).toList();
  }

  static Map<String, Object?>? _thingyan(DateTime start, Language language) {
    for (final year in [start.year, start.year + 1]) {
      final o = HolidayYears.find(HolidayCatalog.thingyan.id, year, language);
      if (o == null || o.end.isBefore(start)) continue;
      return {
        'd': _key(o.start.isBefore(start) ? start : o.start),
        'n': o.entry.title(_l10n(language)),
      };
    }
    return null;
  }

  /// Interface text for widgets: Myanmar for Myanmar, English otherwise
  /// (as in [WidgetStrings]).
  static AppLocalizations _l10n(Language language) => l10nFor(language);

  /// Interface text for widgets in [language]'s interface language.
  static AppLocalizations l10nFor(Language language) => lookupAppLocalizations(
    Locale(language == Language.myanmar ? 'my' : 'en'),
  );

  /// The Myanmar year, or the Shan year when [shanYear].
  static String _yearLabel(
    MyanmarDateTime date,
    Language language,
    bool shanYear,
  ) => formatMyanmarDate(
    date.myanmarDate,
    pattern: '&y',
    language: language,
    preferShanYear: shanYear,
  );

  static Map<String, Object?> _year(
    DateTime start,
    Language language,
    CalendarFormat format, {
    required bool shanYear,
  }) {
    final now = MyanmarCalendar.fromWestern(start.year, start.month, start.day);
    int yearOf(MyanmarDateTime date) =>
        shanYear ? date.shanYear : date.myanmarYear;
    // The year number changes on New Year Day (mid-Tagu for Myanmar, around
    // Nadaw for Shan), so find that day either side of [start] by the year
    // number itself.
    int yearAt(int offset) {
      final date = DateTime(start.year, start.month, start.day + offset);
      return yearOf(
        MyanmarCalendar.fromWestern(date.year, date.month, date.day),
      );
    }

    int firstOffset(int lo, int hi, bool Function(int) test) {
      // Smallest offset in (lo, hi] passing [test]; [test] is monotonic.
      while (hi - lo > 1) {
        final mid = (lo + hi) ~/ 2;
        test(mid) ? hi = mid : lo = mid;
      }
      return hi;
    }

    final year = yearOf(now);
    final startOffset = firstOffset(-400, 0, (o) => yearAt(o) >= year);
    final endOffset = firstOffset(0, 400, (o) => yearAt(o) > year);
    DateTime at(int offset) =>
        DateTime(start.year, start.month, start.day + offset);
    final yearStart = at(startOffset);
    final nextStart = at(endOffset);
    return {
      'n': _yearLabel(now, language, shanYear),
      'start': _key(yearStart),
      'end': _key(nextStart),
      'month': now.formatMyanmar('&M', language),
    };
  }

  static String _key(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  static String _monthKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}';
}
