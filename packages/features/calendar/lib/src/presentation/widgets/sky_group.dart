import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

/// Sunrise, sunset, moonrise and moonset on [date] for the city in
/// Settings › Location (Yangon until one is picked), and on a Sabbath when
/// the precepts end at dawn the next morning.
class SkyGroup extends StatelessWidget {
  const SkyGroup({super.key, required this.date});

  final DateTime date;

  static const _sunColor = Color(0xFFF08A1C);

  @override
  Widget build(BuildContext context) {
    // Without the app's strings (some tests), leave it out.
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();
    return ValueListenableBuilder<SkyCity?>(
      valueListenable: SkyLocation.chosen,
      builder: (context, _, _) => _group(context, l10n, SkyLocation.city),
    );
  }

  Widget _group(BuildContext context, AppLocalizations l10n, SkyCity city) {
    final tokens = context.tokens;
    final format = context.calendarFormat;
    final code = Localizations.localeOf(context).languageCode;
    final sky = SkyTimes.on(date, city);
    String time(DateTime? t) => t == null
        ? l10n.skyNoneToday
        : TimeOfDay.fromDateTime(t).format(context);

    // Moonrise and moonset in the order they happen; a missing one last.
    final moon =
        [
          (l10n.moonrise, Icons.north_east_rounded, sky.moonrise, 'moonrise'),
          (l10n.moonset, Icons.south_east_rounded, sky.moonset, 'moonset'),
        ]..sort((a, b) {
          if (a.$3 == null || b.$3 == null) return a.$3 == null ? 1 : -1;
          return a.$3!.compareTo(b.$3!);
        });

    final isSabbath = MyanmarCalendar.getCompleteDateFor(
      date.year,
      date.month,
      date.day,
    ).isSabbath;
    final nextDay = DateTime(date.year, date.month, date.day + 1);
    final dawn = isSabbath ? SkyTimes.on(nextDay, city).dawn : null;

    return AppGroup(
      label: '${l10n.skyTitle} · ${city.name(code)}',
      children: [
        AppRow(
          key: const ValueKey('sky-sunrise'),
          icon: Icons.wb_sunny_outlined,
          iconColor: _sunColor,
          title: l10n.sunrise,
          value: time(sky.sunrise),
        ),
        AppRow(
          key: const ValueKey('sky-sunset'),
          icon: Icons.wb_twilight_rounded,
          iconColor: _sunColor,
          title: l10n.sunset,
          value: time(sky.sunset),
        ),
        for (final (title, icon, at, key) in moon)
          AppRow(
            key: ValueKey('sky-$key'),
            icon: icon,
            iconColor: tokens.moon,
            title: title,
            value: time(at),
          ),
        if (dawn != null)
          AppRow(
            key: const ValueKey('sky-precepts'),
            icon: Icons.brightness_3_outlined,
            iconColor: tokens.sabbath,
            title: l10n.preceptsUntilDawn,
            subtitle: l10n.preceptsDawnOn(format.dayMonth(nextDay)),
            value: time(dawn),
          ),
        AppRow(
          key: const ValueKey('sky-location'),
          title: l10n.skyLocation,
          value: city.name(code),
          tone: AppRowTone.accent,
          chevron: true,
          onTap: () => GoRouter.of(
            context,
          ).go('${RoutePaths.settings}/${RoutePaths.skyLocation}'),
        ),
      ],
    );
  }
}
