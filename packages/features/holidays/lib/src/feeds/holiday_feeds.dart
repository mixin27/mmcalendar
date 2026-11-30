import 'package:flutter/widgets.dart' show Locale;
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';

import '../domain/holiday_year.dart';
import '../presentation/holiday_text.dart';

/// Which days a feed holds.
enum HolidayFeedKind {
  /// Days government offices close.
  publicHolidays,

  /// Every holiday and observance the app shows, and Sabbath days.
  all,
}

/// One subscribable calendar file (`.ics`) of Myanmar holidays, published
/// on the website. Calendar apps re-download it, so it carries several
/// years and stable event ids.
class HolidayFeed {
  const HolidayFeed(this.kind, this.language);

  final HolidayFeedKind kind;

  /// English or Myanmar.
  final Language language;

  /// Every feed the site publishes.
  static const all = [
    HolidayFeed(HolidayFeedKind.publicHolidays, Language.english),
    HolidayFeed(HolidayFeedKind.publicHolidays, Language.myanmar),
    HolidayFeed(HolidayFeedKind.all, Language.english),
    HolidayFeed(HolidayFeedKind.all, Language.myanmar),
  ];

  /// How many years a feed covers, from the year it's built in.
  static const yearCount = 4;

  /// `myanmar-public-holidays-en.ics`.
  String get fileName =>
      '${kind == HolidayFeedKind.publicHolidays ? 'myanmar-public-holidays' : 'myanmar-holidays-and-sabbaths'}'
      '-${_isMyanmar ? 'my' : 'en'}.ics';

  bool get _isMyanmar => language == Language.myanmar;

  /// The name calendar apps show for the subscription.
  String get title => switch ((kind, _isMyanmar)) {
    (HolidayFeedKind.publicHolidays, false) => 'Myanmar public holidays',
    (HolidayFeedKind.publicHolidays, true) => 'မြန်မာ ရုံးပိတ်ရက်များ',
    (HolidayFeedKind.all, false) => 'Myanmar holidays and Sabbath days',
    (HolidayFeedKind.all, true) => 'မြန်မာ ပွဲတော်ရက်များနှင့် ဥပုသ်နေ့များ',
  };

  String get _description => _isMyanmar
      ? 'မြန်မာပြက္ခဒိန် အက်ပ်မှ (mmcalendar.kyawzayartun.com)'
      : 'From the Myanmar Calendar app (mmcalendar.kyawzayartun.com)';

  /// The `.ics` text for [firstYear] and the years after it, [yearCount]
  /// in all. The same years always give the same text, so a regenerated
  /// file only changes when the holidays do.
  String build(int firstYear) {
    final l10n = lookupAppLocalizations(Locale(_isMyanmar ? 'my' : 'en'));
    final format = CalendarFormat(language);
    final lastYear = firstYear + yearCount - 1;
    // Fixed, so regenerating the same years gives the same bytes.
    final stamp = Ics.utc(DateTime.utc(firstYear));
    final lines = <String>[
      'BEGIN:VCALENDAR',
      'VERSION:2.0',
      'PRODID:-//Myanmar Calendar//Holiday feed//${_isMyanmar ? 'MY' : 'EN'}',
      'CALSCALE:GREGORIAN',
      'METHOD:PUBLISH',
      Ics.text('X-WR-CALNAME', title),
      Ics.text('X-WR-CALDESC', _description),
      'X-WR-TIMEZONE:Asia/Yangon',
      'REFRESH-INTERVAL;VALUE=DURATION:P7D',
      'X-PUBLISHED-TTL:P7D',
      'X-MMCALENDAR-YEARS:$firstYear-$lastYear',
    ];

    void event({
      required String uid,
      required DateTime start,
      required DateTime end,
      required String summary,
      String? description,
    }) {
      lines.addAll([
        'BEGIN:VEVENT',
        'UID:$uid@mmcalendar.kyawzayartun.com',
        'DTSTAMP:$stamp',
        'DTSTART;VALUE=DATE:${Ics.date(start)}',
        // All-day events end the day after their last day.
        'DTEND;VALUE=DATE:${Ics.date(DateTime(end.year, end.month, end.day + 1))}',
        Ics.text('SUMMARY', summary),
        if (description != null && description.trim().isNotEmpty)
          Ics.text('DESCRIPTION', description),
        'TRANSP:TRANSPARENT',
        'END:VEVENT',
      ]);
    }

    for (var year = firstYear; year <= lastYear; year++) {
      for (final o in HolidayYears.of(year, Language.english)) {
        final entry = o.entry;
        if (entry.isCustom) continue;
        if (kind == HolidayFeedKind.publicHolidays && !entry.officeClosed) {
          continue;
        }
        event(
          uid: 'holiday-${entry.id}-${Ics.date(o.start)}',
          start: o.start,
          end: o.end,
          summary: entry.title(l10n),
          description: [
            if (entry.officeClosed)
              l10n.holidayReminderBodyPublic(_range(format, o.start, o.end))
            else
              _range(format, o.start, o.end),
            ?entry.about(l10n),
          ].join('\n\n'),
        );
      }
      if (kind == HolidayFeedKind.all) {
        for (
          var d = DateTime(year, 1, 1);
          d.year == year;
          d = DateTime(d.year, d.month, d.day + 1)
        ) {
          final complete = MyanmarCalendar.getCompleteDateFor(
            d.year,
            d.month,
            d.day,
          );
          if (!complete.isSabbath) continue;
          event(
            uid: 'sabbath-${Ics.date(d)}',
            start: d,
            end: d,
            summary: l10n.sabbathReminderName,
            description: format.myanmar(complete.myanmar, '&M &P &f'),
          );
        }
      }
    }
    lines.add('END:VCALENDAR');
    return Ics.document(lines);
  }

  static String _range(CalendarFormat format, DateTime start, DateTime end) =>
      start == end
      ? format.fullDate(start)
      : '${format.fullDate(start)} – ${format.fullDate(end)}';
}
