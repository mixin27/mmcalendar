import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:notes/notes.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

/// Views › Buddhist Lent: this year's Lent (or the next one), how far
/// through it is, each Sabbath with a tick where the Merit diary logged
/// precepts or meditation, and its full moons. A day opens Day details.
class LentPage extends StatefulWidget {
  const LentPage({super.key, this.today});

  /// Today; now when null.
  final DateTime? today;

  @override
  State<LentPage> createState() => _LentPageState();
}

class _LentPageState extends State<LentPage> {
  late final DateTime _today = DateUtils.dateOnly(
    widget.today ?? DateTime.now(),
  );
  late int _year = (BuddhistLent.currentOrNext(_today)?.start ?? _today).year;

  void _openDay(DateTime day) => GoRouter.of(
    context,
  ).push('${RoutePaths.views}/${RoutePaths.dayView}', extra: day);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final lent = BuddhistLent.ofYear(_year);
    return AppPage(
      title: l10n.lentTitle,
      previousTitle: l10n.views,
      actions: [
        IconButton(
          key: const ValueKey('lent-previous-year'),
          tooltip: l10n.previousYear,
          icon: const Icon(Icons.chevron_left_rounded),
          onPressed: () => setState(() => _year--),
        ),
        IconButton(
          key: const ValueKey('lent-next-year'),
          tooltip: l10n.nextYear,
          icon: const Icon(Icons.chevron_right_rounded),
          onPressed: () => setState(() => _year++),
        ),
      ],
      children: lent == null
          ? const []
          : [
              StreamBuilder<List<MeritEntry>>(
                stream:
                    meritRepository?.watchAll() ??
                    Stream.value(const <MeritEntry>[]),
                builder: (context, snapshot) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _groups(context, lent, {
                    for (final e in snapshot.data ?? const <MeritEntry>[])
                      if (e.kind.keepsSabbath) e.date,
                  }),
                ),
              ),
            ],
    );
  }

  List<Widget> _groups(
    BuildContext context,
    BuddhistLent lent,
    Set<DateTime> kept,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final format = context.calendarFormat;
    final t = context.tokens;
    String myanmar(DateTime d, String pattern) => format.myanmar(
      MyanmarCalendar.getCompleteDateFor(d.year, d.month, d.day).myanmar,
      pattern,
    );
    String when(DateTime d) => d == _today ? l10n.today : format.shortDate(d);

    final inLent = lent.contains(_today);
    final day = lent.dayOf(_today);
    final headline = day < 0
        ? l10n.lentBeginsIn(format.number(-day))
        : day == 0
        ? l10n.lentBeginsToday
        : day == lent.length
        ? l10n.lentEndsToday
        : inLent
        ? l10n.lentDayOf(format.number(day), format.number(lent.length))
        : null;
    final range =
        '${format.dayMonth(lent.start)} – ${format.dayMonth(lent.end)} '
        '${format.westernNumber(lent.end.year)}';
    final past = lent.sabbaths.where((s) => !s.isAfter(_today)).toList();
    final keptCount = past.where(kept.contains).length;

    return [
      AppGroup(
        children: [
          Padding(
            key: const ValueKey('lent-summary'),
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  headline ?? range,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: t.label,
                  ),
                ),
                const SizedBox(height: 4),
                // The year shown, as the arrows change it.
                if (headline != null)
                  Text(
                    range,
                    key: const ValueKey('lent-range'),
                    style: TextStyle(fontSize: 13, color: t.secondaryLabel),
                  ),
                Text(
                  '${myanmar(lent.start, '&y &M &P')} – '
                  '${myanmar(lent.end, '&M &P')}',
                  style: TextStyle(fontSize: 13, color: t.secondaryLabel),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: lent.progressOn(_today),
                    minHeight: 8,
                    color: t.sabbath,
                    backgroundColor: t.sabbathSoft,
                  ),
                ),
                if (inLent && day > 0 && day < lent.length) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.lentDaysLeft(format.number(lent.daysLeftOn(_today))),
                    style: TextStyle(fontSize: 13, color: t.secondaryLabel),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 22),
      AppGroup(
        label: l10n.lentSabbaths,
        footer: l10n.lentSabbathsFooter,
        children: [
          if (past.isNotEmpty)
            AppRow(
              key: const ValueKey('lent-kept'),
              icon: Icons.spa_outlined,
              iconColor: meritColor,
              title: l10n.lentKept(
                format.number(keptCount),
                format.number(past.length),
              ),
            ),
          for (final sabbath in lent.sabbaths)
            AppRow(
              key: ValueKey('lent-sabbath-${sabbath.month}-${sabbath.day}'),
              title: when(sabbath),
              subtitle: myanmar(sabbath, '&M &P &f'),
              trailing: kept.contains(sabbath)
                  ? Icon(
                      Icons.check_circle_rounded,
                      key: ValueKey(
                        'lent-kept-${sabbath.month}-${sabbath.day}',
                      ),
                      color: meritColor,
                    )
                  : null,
              selected: sabbath == _today,
              chevron: true,
              onTap: () => _openDay(sabbath),
            ),
        ],
      ),
      const SizedBox(height: 22),
      AppGroup(
        label: l10n.lentFullMoons,
        children: [
          for (final moon in lent.fullMoons)
            AppRow(
              icon: Icons.circle,
              iconColor: t.moon,
              title: myanmar(moon, '&M &P'),
              subtitle: moon == lent.start
                  ? l10n.lentBegins
                  : moon == lent.end
                  ? l10n.lentEnds
                  : null,
              value: when(moon),
              chevron: true,
              onTap: () => _openDay(moon),
            ),
        ],
      ),
    ];
  }
}
