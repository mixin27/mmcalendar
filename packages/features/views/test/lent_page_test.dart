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
import 'package:shared_ui_kit/shared_ui_kit.dart';
import 'package:views/views.dart';

late AppDatabase _db;
late MeritRepository _merit;

final _today = DateTime(2026, 9, 10);

Future<void> _pump(WidgetTester tester, Language language) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(390, 3000);
  addTearDown(tester.view.reset);
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => LentPage(today: _today),
      ),
      GoRoute(
        path: '/views/day',
        builder: (_, state) => Text('day ${state.extra}'),
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      locale: Locale(language == Language.myanmar ? 'my' : 'en'),
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.build(
        style: AppStyle.clear,
        colorScheme: AppColorSchemes.modernLight,
      ),
      builder: (context, child) =>
          CalendarLanguageScope(language: language, child: child!),
    ),
  );
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 80)),
  );
  await tester.pumpAndSettle();
}

// Drift's stream cleanup runs a zero-length timer after the tree goes.
Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(Duration.zero);
}

void main() {
  setUpAll(() {
    _db = AppDatabase(NativeDatabase.memory());
    _merit = MeritRepository(_db.meritDao);
    GetIt.instance.registerSingleton<MeritRepository>(_merit);
  });
  setUp(() => _db.delete(_db.meritEntries).go());

  final lent = BuddhistLent.ofYear(2026)!;

  testWidgets('this Lent: the day, its Sabbaths ticked, its full moons', (
    tester,
  ) async {
    // Precepts on the Waso full moon; a donation doesn't count.
    await tester.runAsync(() async {
      await _merit.add(lent.start, MeritKind.precepts);
      await _merit.add(lent.sabbaths[1], MeritKind.donation, amount: 1000);
    });
    await _pump(tester, Language.english);

    expect(
      find.text('Day ${lent.dayOf(_today)} of ${lent.length}'),
      findsOneWidget,
    );
    final past = lent.sabbaths.where((s) => !s.isAfter(_today)).length;
    expect(find.text('1 of $past kept'), findsOneWidget);
    expect(find.byKey(const ValueKey('lent-kept-7-29')), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('lent-sabbath-'),
      ),
      findsNWidgets(lent.sabbaths.length),
    );
    expect(find.text('Lent ends'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('lent-sabbath-7-29')));
    await tester.pumpAndSettle();
    expect(find.text('day ${lent.start}'), findsOneWidget);
    await _unmount(tester);
  });

  testWidgets('next year counts down to it', (tester) async {
    await _pump(tester, Language.english);
    await tester.tap(find.byKey(const ValueKey('lent-next-year')));
    await tester.pumpAndSettle();
    final next = BuddhistLent.ofYear(2027)!;
    final days = next.start.difference(_today).inDays;
    expect(find.text('Lent begins in $days days'), findsOneWidget);
    expect(find.byKey(const ValueKey('lent-kept')), findsNothing);
    await _unmount(tester);
  });

  testWidgets('in Myanmar', (tester) async {
    await _pump(tester, Language.myanmar);
    expect(find.text('ဝါတွင်း ဥပုသ်နေ့များ'), findsOneWidget);
    expect(find.textContaining('၈၉ ရက်အနက်'), findsOneWidget);
    await _unmount(tester);
  });
}
