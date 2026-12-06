import 'dart:convert';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;

import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:home_widget/home_widget.dart';
import 'package:home_widgets/src/domain/entities/widget_data.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart' show MoonPhaseState;
import 'package:shared_widget_payload/shared_widget_payload.dart';
import 'package:workmanager/workmanager.dart';

import '../../domain/entities/widget_config.dart';
import '../../home_widget_configuration.dart';
import '../payload/widget_palettes.dart';
import '../services/widget_actions.dart';
import '../services/widget_update_service.dart';

/// Loads the next two weeks of events for the Agenda widget.
typedef WidgetEventsLoader =
    Future<List<WidgetAgendaEvent>> Function(DateTime start, DateTime end);

class WidgetLocalDataSource {
  static const String _configKey = 'widget_config';
  static const String _periodicTaskName = homeWidgetPeriodicTaskId;
  static const String _payloadEndKey = 'widget_payload_end_date';
  static const String _legacyClearedKey = 'widget_legacy_cleared_v2';

  final SharedPreferences sharedPreferences;

  /// Null in the background isolate, where the events database isn't open;
  /// the last written events are kept instead.
  final WidgetEventsLoader? loadEvents;

  /// Day notes' previews over a range; null where notes aren't open.
  final Future<Map<DateTime, String>> Function(DateTime start, DateTime end)?
  loadNotes;

  /// Countdown pins with their next dates; null in the background isolate,
  /// where the last written pins are kept.
  final Future<List<WidgetPin>> Function(DateTime today, Language language)?
  loadPins;

  /// Birthdays over a range; null in the background isolate, where the
  /// last loaded ones are kept.
  final Future<List<WidgetBirthday>> Function(DateTime start, DateTime end)?
  loadBirthdays;

  WidgetLocalDataSource(
    this.sharedPreferences, {
    this.loadEvents,
    this.loadNotes,
    this.loadPins,
    this.loadBirthdays,
  });

  /// What the phone sends a Wear OS watch (`WearSync.kt` reads it from
  /// here and puts it on the Wearable Data Layer): the next 90 days of
  /// birthdays and the picked city.
  static const wearSyncKey = 'wear_sync';

  /// Builds and saves the widgets' data (see [WidgetPayloadBuilder]) and
  /// redraws every widget.
  Future<void> writePayload({WidgetConfig? config}) async {
    final effective = (config ?? await getWidgetConfig()).copyWith(
      language: resolveCalendarLanguageCode(),
    );
    final today = _dateOnly(DateTime.now());
    final events = await _events(today);
    final notes = await _notes(today);
    final language = Language.fromCode(effective.language);
    final pins = await _pins(today, language);
    final birthdays = await _birthdays(today);
    final city = resolveSkyCity();
    final payload = WidgetPayloadBuilder.build(
      today: today,
      language: language,
      events: events,
      styles: WidgetPalettes.all(app: _appPalette()),
      prefs: effective.toPayload(),
      preferShanYear: resolvePreferShanYear(),
      englishWesternDates: resolveEnglishWesternDates(),
      notes: notes,
      pins: pins,
      city: city,
      birthdays: birthdays,
    );
    await WidgetUpdateService.savePayload(payload);
    await _saveWearSync(today, birthdays, city);
    await sharedPreferences.setString(
      _payloadEndKey,
      today
          .add(const Duration(days: WidgetPayloadBuilder.horizonDays - 1))
          .toIso8601String(),
    );
    if (!(sharedPreferences.getBool(_legacyClearedKey) ?? false)) {
      await WidgetUpdateService.clearLegacyData();
      await sharedPreferences.setBool(_legacyClearedKey, true);
    }
    await WidgetUpdateService.reloadAll();
  }

  static const _birthdaysCacheKey = 'widget_birthdays_cache_v1';

  /// Birthdays over the payload's days, saved for the background refresh,
  /// which can't read people; it uses the last ones.
  Future<List<WidgetBirthday>> _birthdays(DateTime today) async {
    final load = loadBirthdays;
    if (load != null) {
      try {
        final birthdays = await load(
          today,
          today.add(const Duration(days: WidgetPayloadBuilder.horizonDays - 1)),
        );
        await sharedPreferences.setString(
          _birthdaysCacheKey,
          json.encode([for (final b in birthdays) b.toJson()]),
        );
        return birthdays;
      } catch (e) {
        debugPrint('Widget birthdays not loaded: $e');
      }
    }
    final raw = sharedPreferences.getString(_birthdaysCacheKey);
    if (raw == null) return const [];
    try {
      return [
        for (final b in json.decode(raw) as List)
          ?WidgetBirthday.fromJson(Map<String, Object?>.from(b as Map)),
      ];
    } catch (_) {
      return const [];
    }
  }

  /// Saves [wearSync] for the Android side to send to a Wear OS watch.
  /// Unchanged data isn't rewritten, so nothing is sent again.
  Future<void> _saveWearSync(
    DateTime today,
    List<WidgetBirthday> birthdays,
    SkyCity? city,
  ) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    final value = json.encode(wearSync(today, birthdays, city));
    if (sharedPreferences.getString(wearSyncKey) == value) return;
    await sharedPreferences.setString(wearSyncKey, value);
  }

  /// `v` 1, `city` (a [SkyCity] id or null) and `bd`: birthdays from
  /// [today] for [WidgetPayloadBuilder.slimDays] days.
  static Map<String, Object?> wearSync(
    DateTime today,
    List<WidgetBirthday> birthdays,
    SkyCity? city,
  ) {
    final end = today.add(const Duration(days: WidgetPayloadBuilder.slimDays));
    return {
      'v': 1,
      'city': city?.id,
      'bd': [
        for (final b in birthdays)
          if (!b.date.isBefore(today) && b.date.isBefore(end)) b.toJson(),
      ],
    };
  }

  static const _pinsCacheKey = 'widget_pins_cache_v1';

  /// Countdown pins, saved for the background refresh, which can't read
  /// them; it uses the last ones (past ones drop out of the payload).
  Future<List<WidgetPin>> _pins(DateTime today, Language language) async {
    final load = loadPins;
    if (load != null) {
      try {
        final pins = await load(today, language);
        await sharedPreferences.setString(
          _pinsCacheKey,
          json.encode([for (final p in pins) p.toJson()]),
        );
        return pins;
      } catch (e) {
        debugPrint('Widget pins not loaded: $e');
      }
    }
    final raw = sharedPreferences.getString(_pinsCacheKey);
    if (raw == null) return const [];
    try {
      return [
        for (final p in json.decode(raw) as List)
          ?WidgetPin.fromJson(Map<String, Object?>.from(p as Map)),
      ];
    } catch (_) {
      return const [];
    }
  }

  /// The next two weeks of notes; none when they can't be read.
  Future<Map<DateTime, String>> _notes(DateTime today) async {
    final load = loadNotes;
    if (load == null) return const {};
    try {
      return await load(today, today.add(const Duration(days: 14)));
    } catch (e) {
      debugPrint('Widget notes not loaded: $e');
      return const {};
    }
  }

  /// Days of data left before the widgets run out.
  int remainingPayloadDays() {
    final end = DateTime.tryParse(
      sharedPreferences.getString(_payloadEndKey) ?? '',
    );
    if (end == null) return 0;
    return _dateOnly(end).difference(_dateOnly(DateTime.now())).inDays;
  }

  /// Saves the app's light and dark look for the "Follow app" style, so a
  /// background refresh keeps it.
  Future<void> saveAppPalette(WidgetPalette light, WidgetPalette dark) =>
      sharedPreferences.setString(
        WidgetPalettes.appPaletteKey,
        json.encode({'light': light.toJson(), 'dark': dark.toJson()}),
      );

  ({WidgetPalette light, WidgetPalette dark})? _appPalette() {
    final raw = sharedPreferences.getString(WidgetPalettes.appPaletteKey);
    if (raw == null) return null;
    try {
      final map = json.decode(raw) as Map<String, dynamic>;
      return (
        light: WidgetPalette.fromJson(map['light'] as Map<String, dynamic>),
        dark: WidgetPalette.fromJson(map['dark'] as Map<String, dynamic>),
      );
    } catch (_) {
      return null;
    }
  }

  static const _eventsCacheKey = 'widget_events_cache_v2';

  Future<List<WidgetAgendaEvent>> _events(DateTime today) async {
    final loader = loadEvents;
    if (loader == null) {
      // No database here: the cached events, with any ticks made on the
      // widgets since (see WidgetActions).
      return WidgetActions.overlay(
        _cachedEvents(today),
        await WidgetActions.read(),
      );
    }
    try {
      final events = await loader(today, today.add(const Duration(days: 14)));
      await sharedPreferences.setString(
        _eventsCacheKey,
        json.encode([
          for (final e in events)
            {
              'id': e.id,
              'd': e.date.toIso8601String(),
              'ti': e.title,
              'c': e.color,
              't': e.time?.toIso8601String(),
              'done': e.done,
              'rec': e.recurring,
            },
        ]),
      );
      return events;
    } catch (e) {
      debugPrint('Widget events unavailable: $e');
      return WidgetActions.overlay(
        _cachedEvents(today),
        await WidgetActions.read(),
      );
    }
  }

  List<WidgetAgendaEvent> _cachedEvents(DateTime today) {
    final raw = sharedPreferences.getString(_eventsCacheKey);
    if (raw == null) return const [];
    try {
      return [
        for (final e in json.decode(raw) as List)
          WidgetAgendaEvent(
            id: e['id'] as int?,
            date: DateTime.parse(e['d'] as String),
            title: e['ti'] as String,
            color: e['c'] as int,
            time: e['t'] == null ? null : DateTime.parse(e['t'] as String),
            done: e['done'] as bool? ?? false,
            recurring: e['rec'] as bool? ?? false,
          ),
      ].where((e) => !e.date.isBefore(today)).toList();
    } catch (_) {
      return const [];
    }
  }

  /// Generate widget data with specific language
  Future<WidgetData> generateWidgetDataWithLanguage(
    DateTime date,
    String languageCode,
  ) async {
    try {
      final targetLanguage = Language.fromCode(languageCode);

      // Get Myanmar calendar date info
      final myanmarDateTime = MyanmarCalendar.fromWestern(
        date.year,
        date.month,
        date.day,
      );

      // Format dates with correct language
      final myanmarDate = formatMyanmarDate(
        myanmarDateTime.myanmarDate,
        pattern: '&y &M &P &f &Yat',
        language: targetLanguage,
        preferShanYear: resolvePreferShanYear(),
      );
      final westernDate = myanmarDateTime.formatWestern(
        '%d %M %yyyy',
        targetLanguage,
      );

      // Get moon phase
      final moonPhase = _getMoonPhaseName(
        myanmarDateTime.moonPhase,
        targetLanguage,
      );
      final moon = MoonPhaseState.evening(date);

      // Get holidays
      final allHolidays = [
        ...myanmarDateTime.allHolidays,
        ...myanmarDateTime.allAnniversaryDays,
      ];
      final holidays = allHolidays
          .map((h) => TranslationService.translateTo(h, targetLanguage))
          .toList();

      final astrologicalDays = myanmarDateTime.astrologicalDays
          .map((a) => TranslationService.translateTo(a, targetLanguage))
          .toList();

      // Get astrology info
      String? sabbathInfo;
      String? yatyazaInfo;
      String? pyathadaInfo;

      if (myanmarDateTime.isSabbath || myanmarDateTime.isSabbathEve) {
        sabbathInfo = TranslationService.translateTo(
          myanmarDateTime.sabbath,
          targetLanguage,
        );
      }

      if (myanmarDateTime.isYatyaza) {
        yatyazaInfo = TranslationService.translateTo(
          myanmarDateTime.yatyaza,
          targetLanguage,
        );
      }

      if (myanmarDateTime.hasPyathada) {
        pyathadaInfo = TranslationService.translateTo(
          myanmarDateTime.pyathada,
          targetLanguage,
        );
      }

      final weekdayNames = _getWeekdayNames(targetLanguage);
      final moonPhaseNames = _getMoonPhaseNames(targetLanguage);

      final nextMoonPhase = _findNextMoonPhase(myanmarDateTime, targetLanguage);
      final fortnightDayText = myanmarDateTime.formatMyanmar(
        "&ff",
        targetLanguage,
      );

      return WidgetData(
        myanmarDate: myanmarDate,
        westernDate: westernDate,
        moonPhase: moonPhase,
        moonPhaseValue: myanmarDateTime.moonPhase,
        moonIllumination: moon.illumination,
        moonIsWaxing: moon.isWaxing,
        fortnightDay: myanmarDateTime.fortnightDay,
        fortnightDayText: fortnightDayText,
        holidays: holidays,
        astrologicalDays: astrologicalDays,
        sabbathInfo: sabbathInfo,
        yatyazaInfo: yatyazaInfo,
        pyathadaInfo: pyathadaInfo,
        lastUpdated: DateTime.now(),
        weekdayNames: weekdayNames,
        moonPhaseNames: moonPhaseNames,
        nextMoonPhase: nextMoonPhase,
        completeDate: myanmarDateTime.completeDate,
      );
    } catch (e, stackTrace) {
      debugPrint('Error generating widget data with language: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Get widget configuration
  Future<WidgetConfig> getWidgetConfig() async {
    final language = resolveCalendarLanguageCode();
    final configJson = sharedPreferences.getString(_configKey);
    if (configJson == null) {
      debugPrint('No saved config found, using defaults');
      return const WidgetConfig.defaults().copyWith(language: language);
    }

    try {
      final config = json.decode(configJson) as Map<String, dynamic>;
      return WidgetConfig.fromJson(config).copyWith(language: language);
    } catch (e) {
      debugPrint('Error loading config, using defaults: $e');
      return const WidgetConfig.defaults().copyWith(language: language);
    }
  }

  /// Save widget configuration
  Future<void> saveWidgetConfig(WidgetConfig config) async {
    final normalizedConfig = config.copyWith(
      language: resolveCalendarLanguageCode(),
    );
    final configJson = json.encode(normalizedConfig.toJson());
    await sharedPreferences.setString(_configKey, configJson);
    debugPrint('Widget config saved');
  }

  /// Schedule periodic best-effort background refreshes. Daily date rollover is
  /// primarily handled natively by Android receivers + timeline cache.
  Future<void> scheduleUpdates() async {
    try {
      debugPrint('Scheduling initial widget update...');

      // Cancel any existing tasks
      await cancelUpdates();

      // Calculate initial delay to reach 12:01 AM
      final now = DateTime.now();
      final tomorrow = DateTime(now.year, now.month, now.day + 1, 0, 1);
      final initialDelay = tomorrow.difference(now);

      debugPrint('Initial update will run at: $tomorrow');
      debugPrint('Initial delay: ${initialDelay.inMinutes} minutes');
      await schedulePeriodicTask(initialDelay);

      debugPrint('Initial widget update scheduled successfully');
    } catch (e, stackTrace) {
      debugPrint('Failed to schedule initial update: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Schedule a 24h periodic fallback background refresh task.
  Future<void> schedulePeriodicTask([Duration? initialDelay]) async {
    try {
      debugPrint('Scheduling periodic 24h widget updates...');

      await Workmanager().registerPeriodicTask(
        _periodicTaskName,
        _periodicTaskName,
        frequency: const Duration(hours: 24),
        initialDelay: initialDelay,
        flexInterval: const Duration(minutes: 15),
        constraints: Constraints(
          networkType: NetworkType.notRequired,
          requiresBatteryNotLow: false,
          requiresCharging: false,
          requiresDeviceIdle: false,
          requiresStorageNotLow: false,
        ),
        existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
      );
      debugPrint('Periodic widget updates scheduled successfully');
    } catch (e) {
      debugPrint('Failed to schedule periodic updates: $e');
    }
  }

  /// Cancel scheduled updates
  Future<void> cancelUpdates() async {
    try {
      await Workmanager().cancelByUniqueName(_periodicTaskName);
      debugPrint('Widget updates cancelled');
    } catch (e) {
      debugPrint('Error cancelling updates: $e');
    }
  }

  DateTime _dateOnly(DateTime input) =>
      DateTime(input.year, input.month, input.day);

  /// Check if widget is active on home screen
  Future<bool> isWidgetActive() async {
    try {
      final widgetIds = await HomeWidget.getInstalledWidgets();

      final isActive = widgetIds.isNotEmpty;
      debugPrint('Widget active: $isActive (${widgetIds.length} instances)');
      return isActive;
    } catch (e) {
      debugPrint('Error checking widget status: $e');
      return false;
    }
  }

  /// Check if automatic updates are scheduled
  Future<bool> isUpdateScheduled() async {
    try {
      // WorkManager doesn't provide a direct way to check if a task is scheduled
      // We'll store this info in SharedPreferences
      return sharedPreferences.getBool('widget_updates_scheduled') ?? false;
    } catch (e) {
      debugPrint('Error checking update schedule: $e');
      return false;
    }
  }

  /// Mark updates as scheduled
  Future<void> markUpdatesScheduled(bool scheduled) async {
    await sharedPreferences.setBool('widget_updates_scheduled', scheduled);
  }

  /// Settings › Prefer Shan Year, mirrored here by the settings feature so
  /// background refreshes can read it.
  bool resolvePreferShanYear() =>
      sharedPreferences.getBool(StorageKeys.showShanCalendar) ?? true;

  /// Settings › English for Western dates, mirrored like
  /// [resolvePreferShanYear].
  bool resolveEnglishWesternDates() =>
      sharedPreferences.getBool(StorageKeys.englishWesternDates) ?? false;

  /// Settings › Location, saved by the settings feature; null until a
  /// city is picked.
  SkyCity? resolveSkyCity() {
    final id = sharedPreferences.getString(StorageKeys.skyCity);
    return id == null ? null : SkyCities.byId(id);
  }

  /// Widget language always follows app calendar language.
  String resolveCalendarLanguageCode() {
    final language = sharedPreferences.getString(StorageKeys.calendarLanguage);
    if (language != null && language.isNotEmpty) {
      return language;
    }

    final configuredLanguage = MyanmarCalendar.currentLanguage.code;
    if (configuredLanguage.isNotEmpty) {
      return configuredLanguage;
    }

    return Language.myanmar.code;
  }

  // Helper methods
  String _getMoonPhaseName(int moonPhase, Language language) {
    return TranslationService.getMoonPhaseName(moonPhase, language);
  }

  List<String> _getWeekdayNames(Language language) {
    List<String> items = List.empty(growable: true);
    for (var i = 0; i < 7; i++) {
      final myanmarWeekdayIndex = (1 + i) % 7;
      final weekdayName = TranslationService.getShortWeekdayName(
        myanmarWeekdayIndex,
        language,
      );
      items.add(weekdayName);
    }

    return items;
  }

  List<String> _getMoonPhaseNames(Language language) {
    List<String> items = List.empty(growable: true);
    for (var i = 0; i < 4; i++) {
      final name = _getMoonPhaseName(i, language);
      items.add(name);
    }
    return items;
  }

  String _findNextMoonPhase(MyanmarDateTime date, Language language) {
    final nextFullMoonPhaseDate = MyanmarCalendar.findNextMoonPhase(date, 1);

    final nextNewMoonPhaseDate = MyanmarCalendar.findNextMoonPhase(date, 3);

    // Calculate days from start
    var daysFromStart = 0;
    var moonPhaseName = TranslationService.translateTo("Full Moon", language);
    if (date.moonPhase == 0) {
      daysFromStart = MyanmarCalendar.daysBetween(date, nextFullMoonPhaseDate);
    } else if (date.moonPhase == 2) {
      daysFromStart = MyanmarCalendar.daysBetween(date, nextNewMoonPhaseDate);
      moonPhaseName = TranslationService.translateTo('New Moon', language);
    }

    return "$moonPhaseName in ${daysFromStart}d";
  }
}
