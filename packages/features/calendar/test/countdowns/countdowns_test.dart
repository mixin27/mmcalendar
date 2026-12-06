import 'dart:async';

import 'package:calendar/calendar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:holidays/holidays.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:notes/notes.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

class _FakePins implements CountdownPinsPort {
  _FakePins(List<CountdownPin> pins) : _pins = [...pins];

  final List<CountdownPin> _pins;
  final _changes = StreamController<List<CountdownPin>>.broadcast();

  @override
  Stream<List<CountdownPin>> watchPins() async* {
    yield [..._pins];
    yield* _changes.stream;
  }

  @override
  Future<void> pin(CountdownPinKind kind, String ref) async {
    _pins.add(CountdownPin(kind: kind, ref: ref, createdAt: DateTime(2027)));
    _changes.add([..._pins]);
  }

  @override
  Future<void> unpin(CountdownPinKind kind, String ref) async {
    _pins.removeWhere((p) => p.kind == kind && p.ref == ref);
    _changes.add([..._pins]);
  }
}

CountdownPin _pin(CountdownPinKind kind, String ref) =>
    CountdownPin(kind: kind, ref: ref, createdAt: DateTime(2027));

CalendarEventItem _event(int id, String title, DateTime day) =>
    CalendarEventItem(
      id: id,
      title: title,
      eventDate: day,
      isAllDay: true,
      category: const CalendarEventCategory(
        name: 'Health',
        iconName: 'heart',
        colorCode: 1,
      ),
      isRecurring: false,
    );

final _thingyan = HolidayCatalog.thingyan.id;

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  final thingyan2027 = HolidayYears.find(_thingyan, 2027, Language.english)!;
  final thingyan2028 = HolidayYears.find(_thingyan, 2028, Language.english)!;

  group('Countdowns.resolve', () {
    test('a holiday counts to this year, then next year once over', () {
      final pins = [_pin(CountdownPinKind.holiday, _thingyan)];
      final before = Countdowns.resolve(
        pins: pins,
        today: DateTime(2027, 1, 10),
        language: Language.english,
      ).single;
      expect(before.date, thingyan2027.start);
      expect(before.title(en), thingyan2027.entry.title(en));

      // While it's on, it counts as today.
      final during = thingyan2027.start.add(const Duration(days: 1));
      final on = Countdowns.resolve(
        pins: pins,
        today: during,
        language: Language.english,
      ).single;
      expect(on.daysFrom(during), 0);

      final after = Countdowns.resolve(
        pins: pins,
        today: thingyan2027.end.add(const Duration(days: 1)),
        language: Language.english,
      ).single;
      expect(after.date, thingyan2028.start);
    });

    test('an event counts to its first occurrence from today', () {
      final today = DateTime(2027, 3, 1);
      final c = Countdowns.resolve(
        pins: [_pin(CountdownPinKind.event, '7')],
        today: today,
        language: Language.english,
        events: {
          DateTime(2027, 2, 20): [_event(7, 'Dentist', DateTime(2027, 2, 20))],
          DateTime(2027, 3, 9): [
            _event(5, 'Gym', DateTime(2027, 3, 9)),
            _event(7, 'Dentist', DateTime(2027, 3, 9)),
          ],
          DateTime(2027, 3, 4): [_event(8, 'Other', DateTime(2027, 3, 4))],
        },
      ).single;
      expect(c.date, DateTime(2027, 3, 9));
      expect(c.title(en), 'Dentist');
      expect(c.daysFrom(today), 8);
    });

    test('a birthday counts to the next one, with the age', () {
      final mother = Person(
        id: 3,
        name: 'Daw Mya',
        birth: DateTime(1960, 3, 16),
        celebrates: Celebrates.western,
      );
      final c = Countdowns.resolve(
        pins: [_pin(CountdownPinKind.birthday, '3')],
        today: DateTime(2027, 3, 1),
        language: Language.english,
        people: [mother],
      ).single;
      expect(c.date, DateTime(2027, 3, 16));
      expect(c.birthday!.turns, 67);
      expect(c.title(en), "Daw Mya's birthday");
    });

    test('soonest first; ones with no next date last', () {
      final today = DateTime(2027, 3, 1);
      final all = Countdowns.resolve(
        pins: [
          _pin(CountdownPinKind.holiday, _thingyan),
          _pin(CountdownPinKind.event, '99'), // passed or not found
          _pin(CountdownPinKind.birthday, '3'),
        ],
        today: today,
        language: Language.english,
        people: [Person(id: 3, name: 'Ko Ko', birth: DateTime(2000, 3, 5))],
      );
      expect(all.map((c) => c.pin.kind), [
        CountdownPinKind.birthday,
        CountdownPinKind.holiday,
        CountdownPinKind.event,
      ]);
      expect(all.last.date, isNull);
    });
  });

  group('Home Countdowns', () {
    Future<_FakePins> pump(
      WidgetTester tester,
      Widget child, {
      List<CountdownPin> pins = const [],
      Locale locale = const Locale('en'),
    }) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(390, 1200);
      addTearDown(tester.view.reset);
      final port = _FakePins(pins);
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => switch (child) {
              CountdownsPage(:final today) => CountdownsPage(
                today: today,
                port: port,
              ),
              CountdownsGroup(:final today) => Scaffold(
                body: SingleChildScrollView(
                  child: CountdownsGroup(today: today, port: port),
                ),
              ),
              _ => child,
            },
          ),
          GoRoute(
            path: '/home/countdowns',
            builder: (_, _) => const Text('countdowns page'),
          ),
          GoRoute(
            path: '/home/holiday/:id',
            builder: (_, s) => Text('holiday ${s.pathParameters['id']}'),
          ),
        ],
      );
      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          locale: locale,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.build(
            style: AppStyle.clear,
            colorScheme: AppColorSchemes.modernLight,
          ),
          builder: (context, child) => CalendarLanguageScope(
            language: locale.languageCode == 'my'
                ? Language.myanmar
                : Language.english,
            child: child!,
          ),
        ),
      );
      await tester.pumpAndSettle();
      return port;
    }

    final today = DateTime(2027, 1, 10);
    final days = thingyan2027.start.difference(today).inDays;
    final thingyanName = thingyan2027.entry.title(en);

    testWidgets('shows nothing until something is pinned', (tester) async {
      final port = await pump(tester, CountdownsGroup(today: today));
      expect(find.byKey(const ValueKey('home-countdowns')), findsNothing);
      await port.pin(CountdownPinKind.holiday, _thingyan);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('home-countdowns')), findsOneWidget);
      expect(find.text(thingyanName), findsOneWidget);
      expect(find.text('$days d'), findsOneWidget);

      await tester.tap(find.text(thingyanName));
      await tester.pumpAndSettle();
      expect(find.text('holiday $_thingyan'), findsOneWidget);
    });

    testWidgets('links to the Countdowns page', (tester) async {
      await pump(
        tester,
        CountdownsGroup(today: today),
        pins: [_pin(CountdownPinKind.holiday, _thingyan)],
      );
      await tester.tap(find.text('Manage countdowns'));
      await tester.pumpAndSettle();
      expect(find.text('countdowns page'), findsOneWidget);
    });

    testWidgets('in Myanmar', (tester) async {
      await pump(
        tester,
        CountdownsGroup(today: today),
        pins: [_pin(CountdownPinKind.holiday, _thingyan)],
        locale: const Locale('my'),
      );
      final my = lookupAppLocalizations(const Locale('my'));
      expect(find.textContaining(my.countdowns), findsWidgets);
      expect(find.text(thingyan2027.entry.title(my)), findsOneWidget);
      expect(find.text(my.calendarDaysShort(days)), findsOneWidget);
    });

    testWidgets('the page lists every pin and removes them', (tester) async {
      final port = await pump(
        tester,
        CountdownsPage(today: today),
        pins: [
          _pin(CountdownPinKind.holiday, _thingyan),
          _pin(CountdownPinKind.event, '99'),
        ],
      );
      expect(find.text(thingyanName), findsOneWidget);
      expect(find.textContaining('Passed'), findsOneWidget);
      await tester.tap(
        find.byKey(ValueKey('countdown-remove-holiday:$_thingyan')),
      );
      await tester.pumpAndSettle();
      expect(find.text(thingyanName), findsNothing);
      await port.unpin(CountdownPinKind.event, '99');
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('countdowns-empty')), findsOneWidget);
    });
  });
}
