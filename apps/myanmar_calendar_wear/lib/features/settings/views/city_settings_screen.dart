import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_wear/app/watch_colors.dart';
import 'package:myanmar_calendar_wear/app/watch_icons.dart';
import 'package:myanmar_calendar_wear/shared/watch_shape.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:myanmar_calendar_wear/shared/watch_scroll_indicator.dart';

/// Picks the city for sunrise and sunset: the phone's (the default) or one
/// of the cities the phone app offers.
class CitySettingsScreen extends StatelessWidget {
  const CitySettingsScreen({
    required this.current,
    required this.phoneCity,
    required this.onCityChanged,
    super.key,
  });

  /// The city picked on the watch; null follows the phone.
  final SkyCity? current;

  /// The phone's city, once it has sent one.
  final SkyCity? phoneCity;
  final ValueChanged<SkyCity?> onCityChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final code = l10n.localeName.startsWith('my') ? 'my' : 'en';
    void pick(SkyCity? city) {
      onCityChanged(city);
      Navigator.pop(context);
    }

    return Scaffold(
      backgroundColor: WatchColors.background,
      body: WatchShape(
        builder: (context, shape, child) {
          final isRound = shape == WearShape.round;
          final edge = isRound ? 28.0 : 12.0;
          return WatchScrollIndicator(
            child: ListView(
              key: const ValueKey('watch-cities'),
              padding: EdgeInsets.fromLTRB(edge, isRound ? 28 : 12, edge, 32),
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    l10n.location,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      color: WatchColors.accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                _CityTile(
                  key: const ValueKey('watch-city-phone'),
                  name: phoneCity == null
                      ? l10n.watchCityFromPhone
                      : l10n.watchCityFromPhoneNamed(phoneCity!.name(code)),
                  selected: current == null,
                  onTap: () => pick(null),
                ),
                for (final city in SkyCities.all)
                  _CityTile(
                    key: ValueKey('watch-city-${city.id}'),
                    name: city.name(code),
                    selected: city == current,
                    onTap: () => pick(city),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CityTile extends StatelessWidget {
  const _CityTile({
    required this.name,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? WatchColors.accentSoft : WatchColors.surface,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            if (selected)
              const Padding(
                padding: EdgeInsets.only(right: 8),
                child: WatchIcon(
                  WatchIcons.checkCircleFilled,
                  size: 16,
                  color: WatchColors.accent,
                ),
              ),
            Expanded(
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 13,
                  color: selected ? WatchColors.label : WatchColors.secondary,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
