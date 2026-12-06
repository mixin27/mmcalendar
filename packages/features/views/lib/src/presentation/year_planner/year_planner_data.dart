import 'package:holidays/holidays.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';

import '../../domain/entities/year_data.dart';

/// One day on the year planner.
class PlannerDay {
  const PlannerDay({
    required this.label,
    this.closed = false,
    this.sabbath = false,
    this.fullMoon = false,
    this.newMoon = false,
  });

  /// The day of the month, in the calendar's digits.
  final String label;

  /// A public holiday: offices are closed.
  final bool closed;
  final bool sabbath;
  final bool fullMoon;
  final bool newMoon;
}

/// One month on the year planner.
class PlannerMonth {
  const PlannerMonth({
    required this.title,
    required this.myanmarMonths,
    required this.leading,
    required this.days,
  });

  /// "January".
  final String title;

  /// The Myanmar months the Western month spans: "Pyatho – Tabodwe".
  final String myanmarMonths;

  /// Empty cells before day 1; weeks start on Sunday.
  final int leading;
  final List<PlannerDay> days;
}

/// A public holiday in the list under the months.
class PlannerHoliday {
  const PlannerHoliday({required this.date, required this.title});

  /// "13 Apr", or "13 – 17 Apr" for several days.
  final String date;
  final String title;
}

/// Everything the year planner page shows, as text: built from the app's
/// calendar and localizations, so the page itself needs neither.
class YearPlannerData {
  const YearPlannerData({
    required this.year,
    required this.title,
    required this.subtitle,
    required this.weekdays,
    required this.months,
    required this.holidaysTitle,
    required this.holidays,
    required this.legendClosed,
    required this.legendSabbath,
    required this.legendFullMoon,
    required this.legendNewMoon,
  });

  final int year;

  /// "2027".
  final String title;

  /// "Myanmar years 1388–1389".
  final String subtitle;

  /// Short weekday names from Sunday.
  final List<String> weekdays;
  final List<PlannerMonth> months;
  final String holidaysTitle;
  final List<PlannerHoliday> holidays;
  final String legendClosed;
  final String legendSabbath;
  final String legendFullMoon;
  final String legendNewMoon;

  /// The planner for [data]'s year: [holidays] are that year's holiday
  /// occurrences (see [HolidayYears.of]); only office-closed ones are
  /// marked and listed.
  factory YearPlannerData.build(
    YearData data, {
    required CalendarFormat format,
    required AppLocalizations l10n,
    required List<HolidayOccurrence> holidays,
  }) {
    final closed = holidays.where((h) => h.entry.officeClosed).toList();
    bool isClosed(DateTime day) => closed.any((h) => h.contains(day));

    String myanmarMonth(CompleteDate date) =>
        format.myanmar(date.myanmar, '&M');

    final months = [
      for (final month in data.months)
        PlannerMonth(
          title: format.month(month.monthNumber),
          myanmarMonths: _span(
            myanmarMonth(month.dates.first),
            myanmarMonth(month.dates.last),
          ),
          leading: month.firstDay.weekday % 7,
          days: [
            for (final day in month.dates)
              PlannerDay(
                label: format.westernNumber(day.westernDay),
                closed: isClosed(
                  DateTime(day.westernYear, day.westernMonth, day.westernDay),
                ),
                sabbath: day.isSabbath,
                fullMoon: day.isFullMoon,
                newMoon: day.isNewMoon,
              ),
          ],
        ),
    ];

    final first = data.months.first.dates.first;
    final last = data.months.last.dates.last;
    final years = _span(
      format.myanmar(first.myanmar, '&y'),
      format.myanmar(last.myanmar, '&y'),
    );

    String dates(HolidayOccurrence h) {
      if (h.length == 1) return format.dayMonth(h.start);
      if (h.start.month == h.end.month) {
        return '${format.westernNumber(h.start.day)} – '
            '${format.dayMonth(h.end)}';
      }
      return '${format.dayMonth(h.start)} – ${format.dayMonth(h.end)}';
    }

    return YearPlannerData(
      year: data.year,
      title: format.westernNumber(data.year),
      subtitle: l10n.yearPlannerMyanmarYears(years),
      // DateTime.weekday 7 is Sunday, then Monday (1) to Saturday (6).
      weekdays: [
        for (final weekday in const [7, 1, 2, 3, 4, 5, 6])
          format.weekdayOf(weekday, short: true),
      ],
      months: months,
      holidaysTitle: l10n.yearPlannerPublicHolidays,
      holidays: [
        for (final h in closed)
          PlannerHoliday(date: dates(h), title: h.entry.title(l10n)),
      ],
      legendClosed: l10n.yearPlannerPublicHolidays,
      legendSabbath: l10n.sabbath,
      legendFullMoon: format.translate('Full Moon'),
      legendNewMoon: format.translate('New Moon'),
    );
  }

  static String _span(String from, String to) =>
      from == to ? from : '$from – $to';
}
