import 'package:material_ui/material_ui.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

import 'year_planner_data.dart';

/// Paper the year planner is laid out for, in PDF points (1/72 inch).
enum PlannerPaper {
  a4(595.28, 841.89),
  letter(612, 792);

  const PlannerPaper(this.width, this.height);

  final double width;
  final double height;

  /// The page's size in points, upright or sideways.
  Size size({required bool landscape}) =>
      landscape ? Size(height, width) : Size(width, height);
}

/// The year planner page, laid out at the paper's size in points, in print
/// colours (dark ink on white) whatever the app theme.
///
/// It reads nothing from the tree except fonts, so it can be built
/// offscreen for the PDF.
class YearPlannerSheet extends StatelessWidget {
  const YearPlannerSheet({
    super.key,
    required this.data,
    required this.landscape,
  });

  final YearPlannerData data;
  final bool landscape;

  static const ink = Color(0xFF1C1B1F);
  static const muted = Color(0xFF6B6A73);
  static const rule = Color(0xFFDAD8DE);
  static const holiday = Color(0xFFC62828);
  static const sabbath = Color(0xFFB7791F);
  static const moon = Color(0xFFF2C94C);

  static TextStyle text(
    double size, {
    FontWeight weight = FontWeight.w400,
    Color color = ink,
    double height = 1.3,
  }) => TextStyle(
    fontFamily: AppTextStyles.family,
    package: AppTextStyles.package,
    fontFamilyFallback: const [AppTextStyles.myanmarFamily],
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
  );

  @override
  Widget build(BuildContext context) {
    final columns = landscape ? 4 : 3;
    final months = Column(
      children: [
        for (var row = 0; row < data.months.length / columns; row++) ...[
          if (row > 0) const SizedBox(height: 8),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var c = 0; c < columns; c++) ...[
                  if (c > 0) const SizedBox(width: 12),
                  Expanded(
                    child: row * columns + c < data.months.length
                        ? _Month(
                            month: data.months[row * columns + c],
                            weekdays: data.weekdays,
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
    final holidays = _Holidays(
      title: data.holidaysTitle,
      holidays: data.holidays,
      columns: landscape ? 1 : 3,
    );

    return ColoredBox(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(28, 24, 28, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Header(data: data),
            const SizedBox(height: 10),
            Expanded(
              child: landscape
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 7, child: months),
                        const SizedBox(width: 16),
                        Expanded(flex: 2, child: holidays),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: months),
                        const SizedBox(height: 6),
                        holidays,
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.data});

  final YearPlannerData data;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          data.title,
          style: YearPlannerSheet.text(30, weight: FontWeight.w800, height: 1),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            data.subtitle,
            style: YearPlannerSheet.text(10, color: YearPlannerSheet.muted),
          ),
        ),
        Wrap(
          spacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _Legend(
              mark: const _DayMark(closed: true, label: '1'),
              label: data.legendClosed,
            ),
            _Legend(
              mark: const _DayMark(fullMoon: true, label: '1'),
              label: data.legendFullMoon,
            ),
            _Legend(
              mark: const _DayMark(newMoon: true, label: '1'),
              label: data.legendNewMoon,
            ),
            _Legend(
              mark: const _DayMark(sabbath: true, label: '1'),
              label: data.legendSabbath,
            ),
          ],
        ),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.mark, required this.label});

  final Widget mark;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(width: 15, height: 15, child: mark),
        const SizedBox(width: 3),
        Text(label, style: YearPlannerSheet.text(7.5)),
      ],
    );
  }
}

class _Month extends StatelessWidget {
  const _Month({required this.month, required this.weekdays});

  final PlannerMonth month;
  final List<String> weekdays;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: 2),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: YearPlannerSheet.rule)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                month.title,
                style: YearPlannerSheet.text(10.5, weight: FontWeight.w700),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  month.myanmarMonths,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: YearPlannerSheet.text(
                    6.5,
                    color: YearPlannerSheet.muted,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 2),
        Row(
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Text(
                  weekdays[i],
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.center,
                  style: YearPlannerSheet.text(
                    5.5,
                    weight: FontWeight.w600,
                    color: i == 0
                        ? YearPlannerSheet.holiday
                        : YearPlannerSheet.muted,
                  ),
                ),
              ),
          ],
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Six week rows always, so every month lines up.
              final cell = Size(
                constraints.maxWidth / 7,
                constraints.maxHeight / 6,
              );
              final cells = [
                for (var i = 0; i < month.leading; i++) null,
                ...month.days,
              ];
              return Wrap(
                children: [
                  for (var i = 0; i < cells.length; i++)
                    SizedBox.fromSize(
                      size: cell,
                      child: cells[i] == null
                          ? null
                          : _DayMark(
                              label: cells[i]!.label,
                              closed: cells[i]!.closed,
                              sabbath: cells[i]!.sabbath,
                              fullMoon: cells[i]!.fullMoon,
                              newMoon: cells[i]!.newMoon,
                              sunday: i % 7 == 0,
                            ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

/// A day number with its marks: red for a public holiday (and Sundays), a
/// filled circle for the full moon, a ring for the new moon, and a dot
/// under other Sabbath days.
class _DayMark extends StatelessWidget {
  const _DayMark({
    required this.label,
    this.closed = false,
    this.sabbath = false,
    this.fullMoon = false,
    this.newMoon = false,
    this.sunday = false,
  });

  final String label;
  final bool closed;
  final bool sabbath;
  final bool fullMoon;
  final bool newMoon;
  final bool sunday;

  @override
  Widget build(BuildContext context) {
    final red = closed || sunday;
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest.shortestSide;
        return Stack(
          alignment: Alignment.center,
          children: [
            if (fullMoon || newMoon)
              Container(
                width: size * .86,
                height: size * .86,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: fullMoon ? YearPlannerSheet.moon : null,
                  border: newMoon
                      ? Border.all(color: YearPlannerSheet.ink, width: .6)
                      : null,
                ),
              ),
            Text(
              label,
              maxLines: 1,
              style: YearPlannerSheet.text(
                size * .42,
                height: 1,
                weight: closed ? FontWeight.w800 : FontWeight.w500,
                color: red ? YearPlannerSheet.holiday : YearPlannerSheet.ink,
              ),
            ),
            if (sabbath && !fullMoon && !newMoon)
              Positioned(
                bottom: size * .04,
                child: Container(
                  width: size * .13,
                  height: size * .13,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: YearPlannerSheet.sabbath,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Holidays extends StatelessWidget {
  const _Holidays({
    required this.title,
    required this.holidays,
    required this.columns,
  });

  final String title;
  final List<PlannerHoliday> holidays;
  final int columns;

  @override
  Widget build(BuildContext context) {
    final perColumn = (holidays.length / columns).ceil();
    Widget row(PlannerHoliday h) => Padding(
      padding: const EdgeInsets.only(bottom: 1.5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // One line, shrunk if needed: Myanmar ranges are long.
          SizedBox(
            width: 46,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                h.date,
                maxLines: 1,
                style: YearPlannerSheet.text(
                  6.5,
                  weight: FontWeight.w600,
                  color: YearPlannerSheet.holiday,
                ),
              ),
            ),
          ),
          const SizedBox(width: 3),
          Expanded(child: Text(h.title, style: YearPlannerSheet.text(6.5))),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, style: YearPlannerSheet.text(8.5, weight: FontWeight.w700)),
        const SizedBox(height: 3),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var c = 0; c < columns; c++) ...[
              if (c > 0) const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final h
                        in holidays.skip(c * perColumn).take(perColumn))
                      row(h),
                  ],
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
