import 'package:calendar/src/presentation/widgets/sky_group.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

Future<void> _pump(WidgetTester tester, DateTime date) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(390, 1200);
  addTearDown(tester.view.reset);
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => Scaffold(
          body: SingleChildScrollView(child: SkyGroup(date: date)),
        ),
      ),
      GoRoute(
        path: '/settings/location',
        builder: (_, _) => const Text('location page'),
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      locale: const Locale('en'),
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.build(
        style: AppStyle.clear,
        colorScheme: AppColorSchemes.modernLight,
      ),
      builder: (context, child) =>
          CalendarLanguageScope(language: Language.english, child: child!),
    ),
  );
  await tester.pumpAndSettle();
}

String _time(DateTime t) =>
    '${t.hour % 12 == 0 ? 12 : t.hour % 12}:'
    '${t.minute.toString().padLeft(2, '0')} ${t.hour < 12 ? 'AM' : 'PM'}';

void main() {
  tearDown(() => SkyLocation.chosen.value = null);

  testWidgets('Yangon until a city is picked, then that city', (tester) async {
    final day = DateTime(2026, 1, 15);
    await _pump(tester, day);
    final yangon = SkyTimes.on(day, SkyCities.yangon);
    expect(find.text('SUN & MOON · YANGON'), findsOneWidget);
    expect(find.text(_time(yangon.sunrise!)), findsOneWidget);
    expect(find.text(_time(yangon.sunset!)), findsOneWidget);
    expect(find.byKey(const ValueKey('sky-moonrise')), findsOneWidget);
    expect(find.byKey(const ValueKey('sky-moonset')), findsOneWidget);

    final tokyo = SkyCities.byId('tokyo');
    SkyLocation.chosen.value = tokyo;
    await tester.pumpAndSettle();
    expect(find.text('SUN & MOON · TOKYO'), findsOneWidget);
    expect(find.text(_time(SkyTimes.on(day, tokyo).sunrise!)), findsOneWidget);
  });

  testWidgets('no moonrise says so', (tester) async {
    await _pump(tester, DateTime(2026, 12, 1));
    expect(find.text('None today'), findsOneWidget);
  });

  testWidgets('a Sabbath shows when the precepts end', (tester) async {
    var day = DateTime(2026, 1, 1);
    while (!MyanmarCalendar.getCompleteDateFor(
      day.year,
      day.month,
      day.day,
    ).isSabbath) {
      day = day.add(const Duration(days: 1));
    }
    await _pump(tester, day);
    expect(find.text('Precepts until dawn'), findsOneWidget);
    final next = DateTime(day.year, day.month, day.day + 1);
    expect(
      find.text(_time(SkyTimes.on(next, SkyCities.yangon).dawn!)),
      findsOneWidget,
    );
  });

  testWidgets('not on other days; the location row opens settings', (
    tester,
  ) async {
    await _pump(tester, DateTime(2026, 1, 15));
    expect(find.text('Precepts until dawn'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('sky-location')));
    await tester.pumpAndSettle();
    expect(find.text('location page'), findsOneWidget);
  });
}
