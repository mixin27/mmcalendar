import 'package:home_widgets/home_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

import '../../di/settings_injection.dart';

/// Loads and saves the city picked in Settings › Location
/// ([SkyLocation.chosen]). Kept in SharedPreferences so background widget
/// refreshes can read it.
abstract final class SkyLocationStore {
  static Future<void> load() async {
    final id = (await SharedPreferences.getInstance()).getString(
      StorageKeys.skyCity,
    );
    SkyLocation.chosen.value = id == null ? null : SkyCities.byId(id);
  }

  static Future<void> save(SkyCity city) async {
    await (await SharedPreferences.getInstance()).setString(
      StorageKeys.skyCity,
      city.id,
    );
    SkyLocation.chosen.value = city;
  }
}

/// Settings › Location: the city for sunrise, sunset and moon times, from
/// a bundled list. No GPS and no location permission.
class SettingsLocationPage extends StatelessWidget {
  const SettingsLocationPage({super.key});

  Future<void> _pick(SkyCity city) async {
    await SkyLocationStore.save(city);
    // Widgets show the sunrise line once a city is picked.
    if (getIt.isRegistered<WidgetRepository>()) {
      try {
        await getIt<WidgetRepository>().refreshWidget();
      } catch (_) {}
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final code = Localizations.localeOf(context).languageCode;
    return ValueListenableBuilder<SkyCity?>(
      valueListenable: SkyLocation.chosen,
      builder: (context, chosen, _) {
        Widget row(SkyCity city) => AppRow(
          key: ValueKey('sky-city-${city.id}'),
          title: city.name(code),
          selected: chosen == city,
          onTap: () => _pick(city),
        );
        return AppPage(
          title: l10n.skyLocation,
          previousTitle: l10n.settings,
          children: [
            AppGroup(
              label: l10n.skyLocationMyanmar,
              footer: l10n.skyLocationFooter,
              children: [
                for (final city in SkyCities.all)
                  if (!city.abroad) row(city),
              ],
            ),
            AppGroup(
              label: l10n.skyLocationAbroad,
              children: [
                for (final city in SkyCities.all)
                  if (city.abroad) row(city),
              ],
            ),
          ],
        );
      },
    );
  }
}
