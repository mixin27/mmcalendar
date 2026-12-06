import 'package:calendar/calendar.dart' show Countdowns;
import 'package:get_it/get_it.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart' show Language;
import 'package:shared_core/shared_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_widget_payload/shared_widget_payload.dart';

import '../data/datasources/widget_local_datasource.dart';
import '../data/repositories/widget_repository_impl.dart';
import '../data/services/widget_sync.dart';
import '../domain/repositories/widget_repository.dart';
import '../domain/usecases/configure_widget.dart';
import '../domain/usecases/get_widget_data.dart';
import '../domain/usecases/schedule_widget_updates.dart';
import '../domain/usecases/update_widget.dart';
import '../presentation/bloc/widget_bloc.dart';

final getIt = GetIt.instance;

Future<void> initHomeWidgetsDependencies() async {
  // Get SharedPreferences instance
  final sharedPreferences = await SharedPreferences.getInstance();

  // Data Sources
  getIt.registerLazySingleton<WidgetLocalDataSource>(
    () => WidgetLocalDataSource(
      sharedPreferences,
      loadEvents: _loadEvents,
      loadNotes: _loadNotes,
      loadPins: _loadPins,
      loadBirthdays: _loadBirthdays,
    ),
  );

  getIt.registerLazySingleton<WidgetSync>(
    () => WidgetSync(
      getIt<WidgetLocalDataSource>(),
      notes: getIt.isRegistered<DayNotesPort>() ? getIt<DayNotesPort>() : null,
      events: getIt.isRegistered<EventMarkersPort>()
          ? getIt<EventMarkersPort>()
          : null,
      watchPins: getIt.isRegistered<CountdownPinsPort>()
          ? (today) =>
                Countdowns.watchApp(today: today, language: Language.english)
                // What the widgets draw: which pin, and on which day.
                .map(
                  (all) => [
                    for (final c in all)
                      if (c.date != null) '${c.pin.id}@${c.date}',
                  ].join(','),
                )
          : null,
      watchBirthdays: birthdaysPort == null
          ? null
          : (today) => birthdaysPort!
                .watchBirthdayMarks(
                  today,
                  today.add(
                    const Duration(days: WidgetPayloadBuilder.horizonDays - 1),
                  ),
                )
                .map((all) => Object.hashAll(all)),
    ),
  );

  // Repositories
  getIt.registerLazySingleton<WidgetRepository>(
    () => WidgetRepositoryImpl(getIt<WidgetLocalDataSource>()),
  );

  // Use Cases
  getIt.registerLazySingleton(() => GetWidgetData(getIt<WidgetRepository>()));
  getIt.registerLazySingleton(() => UpdateWidget(getIt<WidgetRepository>()));
  getIt.registerLazySingleton(() => ConfigureWidget(getIt<WidgetRepository>()));
  getIt.registerLazySingleton(() => ScheduleUpdates(getIt<WidgetRepository>()));

  // BLoC
  getIt.registerFactory(
    () => WidgetBloc(
      getWidgetData: getIt<GetWidgetData>(),
      updateWidget: getIt<UpdateWidget>(),
      configureWidget: getIt<ConfigureWidget>(),
      scheduleUpdates: getIt<ScheduleUpdates>(),
      repository: getIt<WidgetRepository>(),
    ),
  );
}

/// Countdown pins still to come, titled in the widgets' language.
Future<List<WidgetPin>> _loadPins(DateTime today, Language language) async {
  if (!getIt.isRegistered<CountdownPinsPort>()) return const [];
  final all = await Countdowns.watchApp(
    today: today,
    language: language,
  ).first.timeout(const Duration(seconds: 5));
  final l10n = WidgetPayloadBuilder.l10nFor(language);
  return [
    for (final c in all)
      if (c.date != null)
        WidgetPin(
          id: c.pin.id,
          date: c.date!,
          kind: c.pin.kind.name,
          title: c.title(l10n),
        ),
  ];
}

/// Birthdays from [start] to [end], when people are registered.
Future<List<WidgetBirthday>> _loadBirthdays(
  DateTime start,
  DateTime end,
) async {
  final port = birthdaysPort;
  if (port == null) return const [];
  final marks = await port
      .watchBirthdayMarks(start, end)
      .first
      .timeout(const Duration(seconds: 3));
  return [for (final m in marks) WidgetBirthday.fromMark(m)];
}

/// Day notes' previews, when notes are registered.
Future<Map<DateTime, String>> _loadNotes(DateTime start, DateTime end) async {
  if (!getIt.isRegistered<DayNotesPort>()) return const {};
  return getIt<DayNotesPort>()
      .watchNotePreviews(start, end)
      .first
      .timeout(const Duration(seconds: 3));
}

/// The next two weeks of events, when the events feature is registered.
Future<List<WidgetAgendaEvent>> _loadEvents(
  DateTime start,
  DateTime end,
) async {
  if (!getIt.isRegistered<EventMarkersPort>()) return const [];
  final byDay = await getIt<EventMarkersPort>()
      .watchEventMarkers(startDate: start, endDate: end)
      .first
      .timeout(const Duration(seconds: 3));
  final days = byDay.keys.toList()..sort();
  return [
    for (final day in days)
      for (final item in byDay[day]!) WidgetAgendaEvent.fromItem(item, day),
  ]..sort((a, b) {
    final byDate = a.date.compareTo(b.date);
    if (byDate != 0) return byDate;
    if (a.time == null) return -1;
    if (b.time == null) return 1;
    return a.time!.compareTo(b.time!);
  });
}
