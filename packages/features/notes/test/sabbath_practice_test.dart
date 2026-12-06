import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:integrations_database/integrations_database.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:notes/notes.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

class _Bell implements MeditationBell {
  var rings = 0;
  final ends = <DateTime?>[];
  final screen = <bool>[];

  @override
  Future<void> ring() async => rings++;

  @override
  Future<void> scheduleEnd(
    DateTime at, {
    required String title,
    required String body,
  }) async => ends.add(at);

  @override
  Future<void> cancelEnd() async => ends.add(null);

  @override
  Future<void> keepScreenOn(bool on) async => screen.add(on);
}

/// A clock the test moves.
class _Clock {
  _Clock(this.now);
  DateTime now;
  DateTime call() => now;
  void advance(Duration d) => now = now.add(d);
}

late AppDatabase _db;
late MeritRepository _merit;

Widget _app(Widget home, Language language) => MaterialApp.router(
  routerConfig: GoRouter(
    routes: [GoRoute(path: '/', builder: (_, _) => home)],
  ),
  locale: Locale(language == Language.myanmar ? 'my' : 'en'),
  localizationsDelegates: appLocalizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  theme: AppTheme.build(
    style: AppStyle.clear,
    colorScheme: AppColorSchemes.modernLight,
  ),
  builder: (context, child) =>
      CalendarLanguageScope(language: language, child: child!),
);

/// Drift streams end only once the page is gone.
Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(Duration.zero);
}

Future<void> _settle(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 80)),
  );
  await tester.pumpAndSettle();
}

/// The first Sabbath day of December 2026.
DateTime _sabbath() {
  for (var d = 1; d <= 31; d++) {
    if (MyanmarCalendar.getCompleteDateFor(2026, 12, d).isSabbath) {
      return DateTime(2026, 12, d);
    }
  }
  throw StateError('no Sabbath');
}

void main() {
  group('MeditationTimer', () {
    test('rings at the start, each interval and the end', () {
      final clock = _Clock(DateTime(2026, 12, 6, 6));
      final ends = <DateTime?>[];
      var rings = 0;
      final timer =
          MeditationTimer(
              clock: clock.call,
              onBell: () => rings++,
              onRunning: ends.add,
              tick: const Duration(days: 1),
            )
            ..length = const Duration(minutes: 20)
            ..interval = const Duration(minutes: 5);
      addTearDown(timer.dispose);

      timer.start();
      expect(rings, 1);
      expect(ends, [DateTime(2026, 12, 6, 6, 20)]);

      for (final minute in [5, 10, 15]) {
        clock.now = DateTime(2026, 12, 6, 6, minute);
        timer.check();
        expect(rings, 1 + minute ~/ 5, reason: 'bell at $minute min');
      }
      // No interval bell on top of the end bell.
      clock.now = DateTime(2026, 12, 6, 6, 20);
      timer.check();
      expect(rings, 5);
      expect(timer.state, MeditationState.finished);
      expect(timer.minutesSat, 20);
      expect(ends.last, isNull);
    });

    test('pausing stops the clock and the end notification', () {
      final clock = _Clock(DateTime(2026, 12, 6, 6));
      final ends = <DateTime?>[];
      final timer = MeditationTimer(
        clock: clock.call,
        onRunning: ends.add,
        tick: const Duration(days: 1),
      )..length = const Duration(minutes: 10);
      addTearDown(timer.dispose);

      timer.start();
      clock.advance(const Duration(minutes: 4));
      timer.pause();
      expect(ends.last, isNull);
      clock.advance(const Duration(hours: 1));
      expect(timer.remaining, const Duration(minutes: 6));

      timer.resume();
      expect(ends.last, clock.now.add(const Duration(minutes: 6)));
      clock.advance(const Duration(minutes: 2));
      timer.stop();
      expect(timer.state, MeditationState.finished);
      expect(timer.minutesSat, 6);
    });

    test('an end found late (the app was away) does not ring again', () {
      final clock = _Clock(DateTime(2026, 12, 6, 6));
      var rings = 0;
      final timer = MeditationTimer(
        clock: clock.call,
        onBell: () => rings++,
        tick: const Duration(days: 1),
      )..length = const Duration(minutes: 5);
      addTearDown(timer.dispose);

      timer.start();
      clock.advance(const Duration(minutes: 30));
      timer.check();
      expect(timer.state, MeditationState.finished);
      expect(rings, 1);
      expect(timer.minutesSat, 5);
    });

    test('the length is fixed while running, and reset restores it', () {
      final timer = MeditationTimer(tick: const Duration(days: 1))
        ..length = const Duration(minutes: 15);
      addTearDown(timer.dispose);
      timer.start();
      timer.length = const Duration(minutes: 45);
      expect(timer.length, const Duration(minutes: 15));
      timer.reset();
      expect(timer.state, MeditationState.ready);
      expect(timer.remaining, const Duration(minutes: 15));
    });
  });

  group('PreceptsStore', () {
    test('keeps one day of ticks and the Five/Eight choice', () async {
      SharedPreferences.setMockInitialValues({});
      final store = PreceptsStore(await SharedPreferences.getInstance());
      final day = DateTime(2026, 12, 9);

      expect(store.eight, isTrue);
      await store.setEight(false);
      expect(store.eight, isFalse);

      await store.setTicked(day, {Precept.killing, Precept.falseSpeech});
      expect(store.ticked(day), {Precept.killing, Precept.falseSpeech});
      expect(store.ticked(day.add(const Duration(days: 1))), isEmpty);
    });

    test('the Five and Eight Precepts', () {
      expect(Precept.five, hasLength(5));
      expect(Precept.eight, hasLength(8));
      expect(Precept.five, contains(Precept.sexualMisconduct));
      expect(Precept.eight, isNot(contains(Precept.sexualMisconduct)));
      expect(Precept.eight, contains(Precept.chastity));
    });
  });

  test('nextSabbathFrom finds the next Sabbath day', () {
    final sabbath = _sabbath();
    expect(nextSabbathFrom(sabbath), sabbath);
    final next = nextSabbathFrom(sabbath.add(const Duration(days: 1)))!;
    expect(next.isAfter(sabbath), isTrue);
    expect(next.difference(sabbath).inDays, inInclusiveRange(6, 9));
  });

  group('SabbathPracticePage', () {
    late _Bell bell;

    setUpAll(() {
      _db = AppDatabase(NativeDatabase.memory());
      _merit = MeritRepository(_db.meritDao);
    });
    setUp(() async {
      await _db.delete(_db.meritEntries).go();
      SharedPreferences.setMockInitialValues({});
      final getIt = GetIt.instance;
      await getIt.reset();
      bell = _Bell();
      getIt
        ..registerSingleton<MeritRepository>(_merit)
        ..registerSingleton<SharedPreferences>(
          await SharedPreferences.getInstance(),
        )
        ..registerSingleton<MeditationBell>(bell);
    });
    tearDownAll(() async {
      await GetIt.instance.reset();
      await _db.close();
    });

    testWidgets('ticking every precept logs them in the Merit diary', (
      tester,
    ) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(390, 2400);
      addTearDown(tester.view.reset);
      final day = _sabbath();
      await tester.pumpWidget(
        _app(SabbathPracticePage(date: day), Language.english),
      );
      await _settle(tester);

      expect(find.text('Sabbath practice'), findsWidgets);
      expect(find.byKey(const ValueKey('practice-next-sabbath')), findsNothing);
      // Eight by default; switch to Five.
      expect(find.byKey(const ValueKey('precept-luxuriousSeats')), findsOne);
      await tester.tap(find.text('Five Precepts'));
      await _settle(tester);
      expect(
        find.byKey(const ValueKey('precept-luxuriousSeats')),
        findsNothing,
      );

      for (final p in Precept.five) {
        await tester.tap(find.byKey(ValueKey('precept-${p.name}')));
      }
      await _settle(tester);
      await tester.tap(find.byKey(const ValueKey('precepts-log')));
      await _settle(tester);

      final entries = (await tester.runAsync(
        () => _merit.watchDay(day).first,
      ))!;
      expect(entries.single.kind, MeritKind.precepts);
      expect(entries.single.note, 'Five Precepts');
      expect(find.byKey(const ValueKey('precepts-logged')), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('a sit rings, keeps the screen on and logs its minutes', (
      tester,
    ) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(390, 2400);
      addTearDown(tester.view.reset);
      final clock = _Clock(DateTime(2026, 12, 6, 6));
      final day = _sabbath();
      await tester.pumpWidget(
        _app(
          SabbathPracticePage(date: day, clock: clock.call),
          Language.english,
        ),
      );
      await _settle(tester);

      await tester.tap(find.byKey(const ValueKey('meditation-length-5')));
      await tester.pump();
      expect(find.text('05:00'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('meditation-start')));
      await tester.pump();
      expect(bell.rings, 1);
      expect(bell.screen.last, isTrue);
      expect(bell.ends.last, DateTime(2026, 12, 6, 6, 5));

      clock.advance(const Duration(minutes: 5));
      await tester.pump(const Duration(seconds: 1));
      expect(bell.rings, 2);
      expect(bell.screen.last, isFalse);
      expect(bell.ends.last, isNull);
      expect(find.text('You sat for 5 min.'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('meditation-log')));
      await _settle(tester);
      final entries = (await tester.runAsync(
        () => _merit.watchDay(day).first,
      ))!;
      expect(entries.single.kind, MeritKind.meditation);
      expect(entries.single.amount, 5);
      expect(find.byKey(const ValueKey('meditation-logged')), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('Myanmar, on another day: the next Sabbath and Pali', (
      tester,
    ) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(390, 2400);
      addTearDown(tester.view.reset);
      final day = _sabbath().add(const Duration(days: 1));
      await tester.pumpWidget(
        _app(SabbathPracticePage(date: day), Language.myanmar),
      );
      await _settle(tester);
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('practice-next-sabbath')), findsOne);
      expect(find.text('ပါဏာတိပါတာ ဝေရမဏီ'), findsOneWidget);
      expect(find.text('ဥပုသ်ကျင့်စဉ်'), findsWidgets);
      await _unmount(tester);
    });
  });
}
