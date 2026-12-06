import 'package:flutter/widgets.dart';
import 'dart:convert';

import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The watch's own settings: the calendar language and the city for
/// sunrise and sunset.
///
/// Interface words follow it as on the phone's widgets: Myanmar for
/// Myanmar, English for the other calendar languages.
class WatchSettings {
  WatchSettings(this.preferences, this.language);

  static const languageKey = 'language';

  /// The city picked on the watch, by [SkyCity.id] as the phone saves it;
  /// unset follows the phone's city.
  static const cityKey = StorageKeys.skyCity;

  /// What the phone app last sent (`PhoneSync.kt` saves it): `city` and
  /// `bd` birthdays.
  static const phoneSyncKey = 'phone_sync';

  /// The calendar languages the watch offers. Zawgyi is left out: watch
  /// fonts draw Unicode Myanmar.
  static const languages = [
    Language.myanmar,
    Language.english,
    Language.shan,
    Language.mon,
    Language.karen,
  ];

  static Future<WatchSettings> load() async {
    final preferences = await SharedPreferences.getInstance();
    return WatchSettings(preferences, languageOf(preferences));
  }

  /// The phone's data, or an empty map.
  static Map<String, Object?> phoneSyncOf(SharedPreferences preferences) {
    final raw = preferences.getString(phoneSyncKey);
    if (raw == null) return const {};
    try {
      return Map<String, Object?>.from(jsonDecode(raw) as Map);
    } on Object {
      return const {};
    }
  }

  /// The city picked on the watch, or null to follow the phone.
  static SkyCity? ownCityOf(SharedPreferences preferences) {
    final id = preferences.getString(cityKey);
    return id == null ? null : SkyCities.byId(id);
  }

  /// The phone's city, once it has sent one.
  static SkyCity? phoneCityOf(SharedPreferences preferences) {
    final id = phoneSyncOf(preferences)['city'];
    return id is String ? SkyCities.byId(id) : null;
  }

  /// The city for sunrise and sunset: the watch's own, else the phone's,
  /// else none.
  static SkyCity? cityOf(SharedPreferences preferences) =>
      ownCityOf(preferences) ?? phoneCityOf(preferences);

  /// Birthdays the phone sent.
  static List<WidgetBirthdayJson> birthdaysOf(SharedPreferences preferences) =>
      [
        for (final raw
            in (phoneSyncOf(preferences)['bd'] as List?) ?? const <Object?>[])
          if (raw is Map) Map<String, Object?>.from(raw),
      ];

  /// The saved language, or Myanmar.
  static Language languageOf(SharedPreferences preferences) {
    final code = preferences.getString(languageKey);
    return languages.firstWhere(
      (language) => language.code == code,
      orElse: () => Language.myanmar,
    );
  }

  final SharedPreferences preferences;
  Language language;

  Future<void> setLanguage(Language value) async {
    language = value;
    await preferences.setString(languageKey, value.code);
  }

  /// The city picked here; null follows the phone.
  SkyCity? get ownCity => ownCityOf(preferences);

  /// The phone's city, once it has sent one.
  SkyCity? get phoneCity => phoneCityOf(preferences);

  Future<void> setCity(SkyCity? value) async {
    if (value == null) {
      await preferences.remove(cityKey);
    } else {
      await preferences.setString(cityKey, value.id);
    }
  }

  /// The interface locale for [language].
  static Locale localeFor(Language language) =>
      Locale(language == Language.myanmar ? 'my' : 'en');
}

/// A birthday as the phone sends it (`d`, `n`, `a`, `m`), for
/// `WidgetBirthday.fromJson`.
typedef WidgetBirthdayJson = Map<String, Object?>;
