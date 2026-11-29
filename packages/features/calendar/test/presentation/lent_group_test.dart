import 'package:calendar/src/presentation/widgets/lent_group.dart';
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
          body: SingleChildScrollView(child: LentGroup(date: date)),
        ),
      ),
      GoRoute(path: '/views/lent', builder: (_, _) => const Text('lent page')),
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

void main() {
  final lent = BuddhistLent.ofYear(2026)!;

  testWidgets('a Lent day shows the count, next Sabbath and full moon', (
    tester,
  ) async {
    final day = DateTime(2026, 9, 10);
    await _pump(tester, day);
    expect(find.text('Day ${lent.dayOf(day)} of 89'), findsOneWidget);
    expect(
      find.text('${lent.daysLeftOn(day)} days until Lent ends'),
      findsOneWidget,
    );
    expect(find.text('Next Sabbath'), findsOneWidget);
    expect(
      find.text('${lent.sabbathsLeftOn(day)} Sabbaths left'),
      findsOneWidget,
    );
    expect(find.text('Tawthalin Full Moon'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('lent-open')));
    await tester.pumpAndSettle();
    expect(find.text('lent page'), findsOneWidget);
  });

  testWidgets('the first and last days say so', (tester) async {
    await _pump(tester, lent.start);
    expect(find.text('Lent begins today'), findsOneWidget);
    await _pump(tester, lent.end);
    expect(find.text('Lent ends today'), findsOneWidget);
    expect(find.text('Next full moon'), findsNothing);
  });

  testWidgets('outside Lent, nothing', (tester) async {
    await _pump(tester, DateTime(2026, 11, 29));
    expect(find.byKey(const ValueKey('lent-progress')), findsNothing);
  });
}
