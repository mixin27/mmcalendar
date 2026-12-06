import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The precepts kept on Sabbath days.
enum Precept {
  killing,
  stealing,
  sexualMisconduct,
  chastity,
  falseSpeech,
  intoxicants,
  eatingAfterNoon,
  entertainment,
  luxuriousSeats;

  /// The Five Precepts, kept every day.
  static const five = [
    killing,
    stealing,
    sexualMisconduct,
    falseSpeech,
    intoxicants,
  ];

  /// The Eight Precepts, kept on Sabbath days.
  static const eight = [
    killing,
    stealing,
    chastity,
    falseSpeech,
    intoxicants,
    eatingAfterNoon,
    entertainment,
    luxuriousSeats,
  ];

  /// The Pali, in the app language's script.
  String pali(AppLocalizations l10n) => switch (this) {
    killing => l10n.preceptKillingPali,
    stealing => l10n.preceptStealingPali,
    sexualMisconduct => l10n.preceptSexualMisconductPali,
    chastity => l10n.preceptChastityPali,
    falseSpeech => l10n.preceptFalseSpeechPali,
    intoxicants => l10n.preceptIntoxicantsPali,
    eatingAfterNoon => l10n.preceptEatingAfterNoonPali,
    entertainment => l10n.preceptEntertainmentPali,
    luxuriousSeats => l10n.preceptLuxuriousSeatsPali,
  };

  /// What it means.
  String meaning(AppLocalizations l10n) => switch (this) {
    killing => l10n.preceptKilling,
    stealing => l10n.preceptStealing,
    sexualMisconduct => l10n.preceptSexualMisconduct,
    chastity => l10n.preceptChastity,
    falseSpeech => l10n.preceptFalseSpeech,
    intoxicants => l10n.preceptIntoxicants,
    eatingAfterNoon => l10n.preceptEatingAfterNoon,
    entertainment => l10n.preceptEntertainment,
    luxuriousSeats => l10n.preceptLuxuriousSeats,
  };
}

/// Today's precept ticks and the Five/Eight choice. Only one day's ticks
/// are kept: another day starts empty.
class PreceptsStore {
  PreceptsStore(this._prefs);

  final SharedPreferences _prefs;

  static const _eightKey = 'sabbath_precepts_eight';
  static const _dayKey = 'sabbath_precepts_day';
  static const _ticksKey = 'sabbath_precepts_ticks';

  /// Whether the Eight Precepts are kept; the default on Sabbath days.
  bool get eight => _prefs.getBool(_eightKey) ?? true;
  Future<void> setEight(bool value) => _prefs.setBool(_eightKey, value);

  /// The precepts ticked on [day].
  Set<Precept> ticked(DateTime day) {
    if (_prefs.getString(_dayKey) != _key(day)) return {};
    return {
      for (final name in _prefs.getStringList(_ticksKey) ?? const <String>[])
        ?Precept.values.where((p) => p.name == name).firstOrNull,
    };
  }

  Future<void> setTicked(DateTime day, Set<Precept> ticked) async {
    await _prefs.setString(_dayKey, _key(day));
    await _prefs.setStringList(_ticksKey, [for (final p in ticked) p.name]);
  }

  static String _key(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
