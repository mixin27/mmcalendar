import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:holidays/holidays.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';
import 'package:views/src/presentation/year_planner/year_planner_data.dart';
import 'package:views/src/presentation/year_planner/year_planner_pdf.dart';
import 'package:views/src/presentation/year_planner/year_planner_sheet.dart';
import 'package:views/views.dart';

class _Analytics implements AnalyticsPort {
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

class _Preview implements MonthPreviewPort {
  @override
  Widget buildMonthPreview({
    required DateTime date,
    void Function(DateTime date)? onDateTap,
  }) => const SizedBox();
}

class _Delivery implements FileDeliveryPort {
  final delivered = <(DeliveredFile, FileDestination)>[];

  @override
  Future<void> deliver(
    DeliveredFile file, {
    FileDestination destination = FileDestination.save,
  }) async => delivered.add((file, destination));
}

Future<YearData> _year(int year) async {
  final repository = ViewsRepositoryImpl(ViewsLocalDataSourceImpl());
  final result = await GetYearView(repository)(year);
  return result.getOrElse(() => throw StateError('no year'));
}

YearPlannerData _planner(YearData year, Language language) =>
    YearPlannerData.build(
      year,
      format: CalendarFormat(language),
      l10n: lookupAppLocalizations(
        Locale(language == Language.myanmar ? 'my' : 'en'),
      ),
      holidays: HolidayYears.of(year.year, language),
    );

void main() {
  group('YearPlannerData', () {
    test('2027: months from Sunday, holidays and moons', () async {
      final year = await _year(2027);
      final planner = _planner(year, Language.english);

      expect(planner.title, '2027');
      expect(planner.months, hasLength(12));
      expect(planner.weekdays.first, 'Sun');
      // 1 January 2027 is a Friday: five empty cells first.
      expect(planner.months.first.leading, 5);
      expect(planner.months.first.title, 'January');
      expect(planner.months[1].days, hasLength(28));

      // Every office-closed holiday is listed and red on its days.
      final closed = HolidayYears.of(
        2027,
        Language.english,
      ).where((h) => h.entry.officeClosed).toList();
      expect(planner.holidays, hasLength(closed.length));
      final thingyan = closed.firstWhere(
        (h) => h.entry.id == HolidayCatalog.thingyan.id,
      );
      final april = planner.months[3];
      expect(april.days[thingyan.start.day - 1].closed, isTrue);
      expect(planner.holidays.map((h) => h.date), contains(contains('Apr')));

      // Full and new moons match the calendar, and they are Sabbaths.
      final dates = year.months.expand((m) => m.dates).toList();
      final days = planner.months.expand((m) => m.days).toList();
      for (var i = 0; i < dates.length; i++) {
        expect(days[i].fullMoon, dates[i].isFullMoon);
        expect(days[i].newMoon, dates[i].isNewMoon);
        expect(days[i].sabbath, dates[i].isSabbath);
      }
      expect(days.where((d) => d.fullMoon).length, inInclusiveRange(12, 13));

      // 2027 spans two Myanmar years.
      expect(
        planner.subtitle,
        matches(RegExp(r'^Myanmar years \d{4} – \d{4}$')),
      );
    });

    test('Myanmar: Myanmar digits and names', () async {
      final planner = _planner(await _year(2027), Language.myanmar);
      expect(planner.title, '၂၀၂၇');
      expect(planner.months.first.days.first.label, '၁');
      expect(planner.holidaysTitle, 'ရုံးပိတ်ရက်များ');
    });
  });

  group('YearPlannerSheet', () {
    for (final landscape in [false, true]) {
      for (final paper in PlannerPaper.values) {
        testWidgets(
          '${paper.name} ${landscape ? 'landscape' : 'portrait'} fits',
          (tester) async {
            final planner = _planner(await _year(2027), Language.myanmar);
            final size = paper.size(landscape: landscape);
            tester.view
              ..devicePixelRatio = 1
              ..physicalSize = size;
            addTearDown(tester.view.reset);
            await tester.pumpWidget(
              Directionality(
                textDirection: TextDirection.ltr,
                child: YearPlannerSheet(data: planner, landscape: landscape),
              ),
            );
            // Overflow would have thrown.
            expect(tester.takeException(), isNull);
            expect(find.text('၂၀၂၇'), findsOneWidget);
          },
        );
      }
    }
  });

  test('the PDF is one page at the paper size', () async {
    // A 1×1 white PNG.
    final png = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8/5+hHgAHggJ/PchI7wAAAABJRU5ErkJggg==',
    );
    final size = PlannerPaper.letter.size(landscape: true);
    final pdf = await buildPlannerPdf((png, size.width, size.height));
    final text = latin1.decode(pdf);
    expect(text, startsWith('%PDF'));
    expect(RegExp(r'/Type\s*/Page\b').allMatches(text), hasLength(1));
    expect(text, contains(RegExp(r'/MediaBox\s*\[0 0 792 612\]')));
  });

  testWidgets('Year view: the planner prints a PDF', (tester) async {
    final getIt = GetIt.instance;
    await getIt.reset();
    final delivery = _Delivery();
    getIt
      ..registerSingleton<AnalyticsPort>(_Analytics())
      ..registerSingleton<MonthPreviewPort>(_Preview())
      ..registerSingleton<FileDeliveryPort>(delivery);
    final repository = ViewsRepositoryImpl(ViewsLocalDataSourceImpl());
    final bloc = ViewsBloc(
      getYearView: GetYearView(repository),
      getWeekView: GetWeekView(repository),
      getDayView: GetDayView(repository),
    )..add(const LoadYearView(2027));
    addTearDown(bloc.close);
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(390, 1200);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.build(
          style: AppStyle.clear,
          colorScheme: AppColorSchemes.modernLight,
        ),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: BlocProvider.value(value: bloc, child: const YearViewPage()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('year-planner')));
    await tester.pumpAndSettle();
    expect(find.text('Year planner'), findsWidgets);
    expect(find.byType(YearPlannerSheet), findsOneWidget);

    await tester.tap(find.text('Landscape'));
    await tester.pumpAndSettle();
    // Painting the page and encoding the PDF are real async work.
    await tester.runAsync(() async {
      await tester.tap(find.byKey(const ValueKey('planner-print')));
      for (var i = 0; i < 100 && delivery.delivered.isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    });
    await tester.pumpAndSettle();

    expect(delivery.delivered, hasLength(1));
    final (file, destination) = delivery.delivered.single;
    expect(destination, FileDestination.print);
    expect(file.name, 'myanmar-calendar-2027.pdf');
    expect(file.isPdf, isTrue);
    expect(latin1.decode(file.bytes.sublist(0, 4)), '%PDF');
  });
}
