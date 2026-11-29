import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

/// Buddhist Lent on a day inside it: how far through it is, the next
/// Sabbath and the next full moon. Nothing outside Lent.
class LentGroup extends StatelessWidget {
  const LentGroup({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final lent = BuddhistLent.containing(date);
    // Without the app's strings (some tests), leave it out.
    final l10n = AppLocalizations.of(context);
    if (lent == null || l10n == null) return const SizedBox.shrink();
    final format = context.calendarFormat;
    final tokens = context.tokens;
    final day = lent.dayOf(date);
    final headline = day == 0
        ? l10n.lentBeginsToday
        : day == lent.length
        ? l10n.lentEndsToday
        : l10n.lentDayOf(format.number(day), format.number(lent.length));
    final sabbath = lent.nextSabbath(date);
    final fullMoon = lent.nextFullMoon(date);
    // "Today" only for the real today, not the day being viewed.
    String when(DateTime d) => DateUtils.isSameDay(d, DateTime.now())
        ? l10n.today
        : format.dayMonth(d);

    return AppGroup(
      label: l10n.lentTitle,
      children: [
        Padding(
          key: const ValueKey('lent-progress'),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                headline,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: tokens.label,
                ),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: lent.progressOn(date),
                  minHeight: 6,
                  color: tokens.sabbath,
                  backgroundColor: tokens.sabbathSoft,
                ),
              ),
              if (day > 0 && day < lent.length) ...[
                const SizedBox(height: 8),
                Text(
                  l10n.lentDaysLeft(format.number(lent.daysLeftOn(date))),
                  style: TextStyle(fontSize: 13, color: tokens.secondaryLabel),
                ),
              ],
            ],
          ),
        ),
        if (sabbath != null)
          AppRow(
            icon: Icons.brightness_3_outlined,
            iconColor: tokens.sabbath,
            title: l10n.lentNextSabbath,
            subtitle: l10n.lentSabbathsLeft(
              format.number(lent.sabbathsLeftOn(date)),
            ),
            value: when(sabbath),
          ),
        if (fullMoon != null)
          AppRow(
            icon: Icons.circle,
            iconColor: tokens.moon,
            title: l10n.lentNextFullMoon,
            subtitle: lentFullMoonName(fullMoon, lent, format, l10n),
            value: when(fullMoon),
          ),
        AppRow(
          key: const ValueKey('lent-open'),
          title: l10n.lentSabbaths,
          tone: AppRowTone.accent,
          chevron: true,
          onTap: () =>
              GoRouter.of(context).go('${RoutePaths.views}/${RoutePaths.lent}'),
        ),
      ],
    );
  }
}

/// "Wagaung Full Moon", or "Lent ends · Thadingyut Full Moon" for the last.
String lentFullMoonName(
  DateTime day,
  BuddhistLent lent,
  CalendarFormat format,
  AppLocalizations l10n,
) {
  final name = format.myanmar(
    MyanmarCalendar.getCompleteDateFor(day.year, day.month, day.day).myanmar,
    '&M &P',
  );
  if (DateUtils.isSameDay(day, lent.start)) return '${l10n.lentBegins} · $name';
  if (DateUtils.isSameDay(day, lent.end)) return '${l10n.lentEnds} · $name';
  return name;
}
