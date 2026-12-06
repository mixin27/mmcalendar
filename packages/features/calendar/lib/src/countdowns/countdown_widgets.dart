import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:holidays/holidays.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes/notes.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

import 'countdowns.dart';

EventMarkersPort? get _events => GetIt.instance.isRegistered<EventMarkersPort>()
    ? GetIt.instance<EventMarkersPort>()
    : null;

/// Builds [Countdowns.watch] for [today] and the calendar language, and
/// keeps the stream until either changes.
class _CountdownsBuilder extends StatefulWidget {
  const _CountdownsBuilder({
    required this.today,
    required this.port,
    required this.builder,
  });

  final DateTime today;
  final CountdownPinsPort port;
  final Widget Function(BuildContext, List<PinnedCountdown>?) builder;

  @override
  State<_CountdownsBuilder> createState() => _CountdownsBuilderState();
}

class _CountdownsBuilderState extends State<_CountdownsBuilder> {
  Stream<List<PinnedCountdown>>? _stream;
  String? _key;

  @override
  Widget build(BuildContext context) {
    final language = context.calendarLanguage;
    final day = DateUtils.dateOnly(widget.today);
    final key = '$day|${language.code}|${identityHashCode(widget.port)}';
    if (key != _key) {
      _key = key;
      _stream = Countdowns.watch(
        pins: widget.port,
        today: day,
        language: language,
        events: _events,
        people: peopleRepository,
      );
    }
    return StreamBuilder<List<PinnedCountdown>>(
      stream: _stream,
      builder: (context, snapshot) => widget.builder(context, snapshot.data),
    );
  }
}

/// One countdown as a row: what, when, and the days left.
class CountdownRow extends StatelessWidget {
  const CountdownRow({
    super.key,
    required this.countdown,
    required this.today,
    this.trailing,
  });

  final PinnedCountdown countdown;
  final DateTime today;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final format = context.calendarFormat;
    final colors = context.tokens;
    final c = countdown;
    final days = c.daysFrom(today);
    final (icon, color) = switch (c.pin.kind) {
      CountdownPinKind.holiday => (AppIcons.starFilled, colors.holiday),
      CountdownPinKind.event => (AppIcons.event, colors.accent),
      CountdownPinKind.birthday => (AppIcons.cake, birthdayColor),
    };
    final date = c.date;
    final subtitle = [
      if (c.holiday != null)
        format.holidayRange(c.holiday!)
      else if (date != null)
        format.dayMonth(date),
      if (c.birthday case final b?)
        l10n.personTurns(ageText(b.turns, l10n.localeName)),
      if (date == null) l10n.countdownPassed,
    ].join(' · ');
    return AppRow(
      key: ValueKey('countdown-${c.pin.id}'),
      icon: icon,
      iconColor: color,
      title: c.title(l10n),
      subtitle: subtitle.isEmpty ? null : subtitle,
      value: days == null
          ? null
          : days == 0
          ? l10n.today
          : l10n.calendarDaysShort(days),
      trailing: trailing,
      chevron: trailing == null,
      onTap: () => openCountdownSource(context, c),
    );
  }
}

/// Opens what [c] counts down to.
void openCountdownSource(BuildContext context, PinnedCountdown c) {
  final router = GoRouter.of(context);
  switch (c.pin.kind) {
    case CountdownPinKind.holiday:
      router.push(
        RoutePaths.holidayInHome(
          c.pin.ref,
          c.holiday?.start.year ?? DateTime.now().year,
        ),
      );
    case CountdownPinKind.event:
      router.push(RoutePaths.eventsDetail(int.parse(c.pin.ref)), extra: c.date);
    case CountdownPinKind.birthday:
      router.push('${RoutePaths.views}/${RoutePaths.people}/${c.pin.ref}');
  }
}

/// Home's Countdowns: the pinned holidays, events and birthdays still to
/// come, soonest first, with a link to the Countdowns page. Shows nothing
/// until something is pinned.
class CountdownsGroup extends StatelessWidget {
  const CountdownsGroup({
    super.key,
    required this.today,
    this.port,
    this.limit = 5,
    this.padding = EdgeInsets.zero,
  });

  final DateTime today;

  /// Defaults to the app's registered port.
  final CountdownPinsPort? port;
  final int limit;

  /// Space around the group, only when it shows.
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final pins = port ?? countdownPins;
    if (pins == null) return const SizedBox.shrink();
    return _CountdownsBuilder(
      today: today,
      port: pins,
      builder: (context, all) {
        final coming = [...?all?.where((c) => c.date != null)];
        if (coming.isEmpty) return const SizedBox.shrink();
        final l10n = AppLocalizations.of(context)!;
        return Padding(
          padding: padding,
          child: AppGroup(
            key: const ValueKey('home-countdowns'),
            label: l10n.countdowns,
            children: [
              for (final c in coming.take(limit))
                CountdownRow(countdown: c, today: today),
              AppRow(
                key: const ValueKey('countdowns-manage'),
                title: l10n.countdownsManage,
                tone: AppRowTone.accent,
                chevron: true,
                onTap: () =>
                    GoRouter.of(context).push(RoutePaths.countdownsPath()),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Every pin, with a way to remove each.
class CountdownsPage extends StatelessWidget {
  const CountdownsPage({super.key, this.port, this.today});

  final CountdownPinsPort? port;

  /// Defaults to now; for tests.
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final pins = port ?? countdownPins;
    final day = today ?? DateTime.now();
    return AppPage(
      title: l10n.countdowns,
      previousTitle: l10n.home,
      children: [
        if (pins == null)
          const SizedBox.shrink()
        else
          _CountdownsBuilder(
            today: day,
            port: pins,
            builder: (context, all) {
              if (all == null) return const SizedBox.shrink();
              if (all.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    l10n.countdownsEmpty,
                    key: const ValueKey('countdowns-empty'),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: context.tokens.secondaryLabel),
                  ),
                );
              }
              return AppGroup(
                children: [
                  for (final c in all)
                    CountdownRow(
                      countdown: c,
                      today: day,
                      trailing: IconButton(
                        key: ValueKey('countdown-remove-${c.pin.id}'),
                        tooltip: l10n.countdownRemove,
                        icon: AppIcon(
                          AppIcons.close,
                          color: context.tokens.secondaryLabel,
                        ),
                        onPressed: () => pins.unpin(c.pin.kind, c.pin.ref),
                      ),
                    ),
                ],
              );
            },
          ),
      ],
    );
  }
}
