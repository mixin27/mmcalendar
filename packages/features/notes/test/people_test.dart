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

late AppDatabase _db;
late PeopleRepository _people;
var _asked = 0;

Person _p(
  int id,
  DateTime birth, {
  Celebrates celebrates = Celebrates.both,
  bool remind = true,
}) => Person(
  id: id,
  name: 'P$id',
  birth: birth,
  celebrates: celebrates,
  remind: remind,
);

Widget _app(Widget home) => MaterialApp.router(
  routerConfig: GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => home),
      GoRoute(
        path: '/views/people/new',
        builder: (_, _) => const PersonFormPage(),
      ),
      GoRoute(
        path: '/views/people/:id',
        builder: (_, state) => Text('person ${state.pathParameters['id']}'),
      ),
    ],
  ),
  locale: const Locale('en'),
  localizationsDelegates: appLocalizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  theme: AppTheme.build(
    style: AppStyle.clear,
    colorScheme: AppColorSchemes.modernLight,
  ),
  builder: (context, child) =>
      CalendarLanguageScope(language: Language.english, child: child!),
);

Future<void> _settle(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 80)),
  );
  await tester.pumpAndSettle();
}

Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(Duration.zero);
}

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  setUpAll(() {
    _db = AppDatabase(NativeDatabase.memory());
    _people = PeopleRepository(
      _db.peopleDao,
      clock: () => DateTime(2026, 11, 1),
      requestPermission: () async {
        _asked++;
        return true;
      },
    );
    GetIt.instance.registerSingleton<PeopleRepository>(_people);
  });
  tearDownAll(() => _db.close());
  setUp(() async {
    _asked = 0;
    await _db.delete(_db.people).go();
  });

  group('birthdays', () {
    test('the widgets and watches get them through the port', () async {
      await _people.add(
        name: 'Ma Hla',
        birth: DateTime(1996, 11, 20),
        celebrates: Celebrates.western,
      );
      final BirthdaysPort port = _people;
      final marks = await port
          .watchBirthdayMarks(DateTime(2026, 11, 1), DateTime(2026, 12, 31))
          .first;
      expect(marks, [
        BirthdayMark(date: DateTime(2026, 11, 20), name: 'Ma Hla', turns: 30),
      ]);
    });

    test('Western birthdays in a range, not the day of birth', () {
      final p = _p(1, DateTime(1990, 3, 16), celebrates: Celebrates.western);
      final days = PeopleRepository.birthdaysBetween(
        [p],
        DateTime(1990, 1, 1),
        DateTime(1992, 12, 31),
      );
      expect(days.keys, [DateTime(1991, 3, 16), DateTime(1992, 3, 16)]);
      final b = days[DateTime(1992, 3, 16)]!.single;
      expect(b.kind, BirthdayKind.western);
      expect(b.turns, 2);
      expect(b.title(l10n), "P1's birthday");
    });

    test('29 February falls on 28 February in other years', () {
      final p = _p(1, DateTime(2000, 2, 29), celebrates: Celebrates.western);
      final days = PeopleRepository.birthdaysBetween(
        [p],
        DateTime(2026, 1, 1),
        DateTime(2028, 12, 31),
      );
      expect(days.keys, [
        DateTime(2026, 2, 28),
        DateTime(2027, 2, 28),
        DateTime(2028, 2, 29),
      ]);
    });

    test('Myanmar birthdays follow the Myanmar date', () {
      final birth = DateTime(1990, 3, 16);
      final p = _p(1, birth, celebrates: Celebrates.myanmar);
      final next = MyanmarRecurrence.next(birth, DateTime(2026, 11, 1))!;
      final days = PeopleRepository.birthdaysBetween(
        [p],
        DateTime(2026, 11, 1),
        next,
      );
      expect(days.keys.single, next);
      expect(days[next]!.single.kind, BirthdayKind.myanmar);
      final a = MyanmarRecurrence.myanmarOf(birth);
      final m = MyanmarRecurrence.myanmarOf(next);
      expect(m.day, a.day);
      expect(p.nextBirthdays(DateTime(2026, 11, 1)).single.date, next);
      // Born 16 Mar 1990: the next one is in March 2027, her 37th.
      expect(days[next]!.single.turns, 37);
    });

    test('a person keeps what they celebrate', () {
      final today = DateTime(2026, 11, 1);
      final birth = DateTime(1990, 3, 16);
      expect(_p(1, birth).nextBirthdays(today), hasLength(2));
      expect(
        _p(
          1,
          birth,
          celebrates: Celebrates.western,
        ).nextBirthdays(today).single.date,
        DateTime(2027, 3, 16),
      );
    });
  });

  group('reminders', () {
    test('8 AM on coming birthdays of people with reminders on', () {
      final now = DateTime(2026, 11, 10, 9);
      final r = PeopleRepository.planReminders(
        [
          // Today, but 8 AM has passed: none.
          _p(1, DateTime(1990, 11, 10), celebrates: Celebrates.western),
          _p(2, DateTime(1985, 11, 20), celebrates: Celebrates.western),
          _p(3, DateTime(1985, 11, 21), remind: false),
          // Beyond the 60 days.
          _p(4, DateTime(1985, 3, 1), celebrates: Celebrates.western),
        ],
        now: now,
        l10n: l10n,
        calendarLanguage: Language.english,
      );
      expect(r, hasLength(1));
      expect(r.single.at, DateTime(2026, 11, 20, 8));
      expect(r.single.key, 2 * 2);
      expect(r.single.title, "P2's birthday");
      expect(r.single.body, 'Turns 41 today');
      expect(r.single.payload, 'birthday_2_2026-11-20');
    });

    test('Myanmar reminders say the Myanmar date; keys differ by kind', () {
      final birth = DateTime(1990, 11, 25);
      final now = DateTime(2026, 11, 1);
      final r = PeopleRepository.planReminders(
        [_p(7, birth)],
        now: now,
        l10n: l10n,
        calendarLanguage: Language.english,
      );
      final myanmar = r.where((x) => x.key == 7 * 2 + 1);
      final western = r.where((x) => x.key == 7 * 2);
      expect(western.single.at, DateTime(2026, 11, 25, 8));
      if (myanmar.isNotEmpty) {
        expect(myanmar.single.title, "P7's Myanmar birthday");
        expect(myanmar.single.body, contains(' · '));
      }
    });
  });

  test(
    'saved people come back, trimmed; reminders ask for permission',
    () async {
      final id = await _people.add(
        name: '  Ma Hla ',
        birth: DateTime(1995, 6, 7), // a Wednesday
        afternoon: true,
        relation: ' ',
      );
      expect(_asked, 1);
      var p = (await _people.all()).single;
      expect(p.id, id);
      expect(p.name, 'Ma Hla');
      expect(p.afternoon, isTrue);
      expect(p.relation, isNull);
      expect(p.detailsOn(DateTime(2026, 11, 1)).sign, BirthSign.rahu);

      await _people.change(
        id,
        name: 'Ma Hla',
        birth: DateTime(1995, 6, 8), // a Thursday: no afternoon sign
        afternoon: true,
        relation: 'Sister',
        celebrates: Celebrates.western,
        remind: false,
      );
      expect(_asked, 1);
      p = (await _people.all()).single;
      expect(p.afternoon, isFalse);
      expect(p.relation, 'Sister');
      expect(p.celebrates, Celebrates.western);
    },
  );

  group('pages', () {
    testWidgets('nobody yet: the add row opens the form, which saves', (
      tester,
    ) async {
      await tester.pumpWidget(_app(PeoplePage(today: DateTime(2026, 11, 1))));
      await _settle(tester);
      expect(find.text('Add person'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('people-add-first')));
      await _settle(tester);
      expect(find.text('New person'), findsOneWidget);
      final save = find.byKey(const ValueKey('person-save'));
      expect(tester.widget<TextButton>(save).onPressed, isNull);
      await tester.enterText(
        find.byKey(const ValueKey('person-name')),
        'Ko Aung',
      );
      await tester.pump();
      await tester.tap(save);
      await _settle(tester);
      final p = (await tester.runAsync(_people.all))!.single;
      expect(p.name, 'Ko Aung');
      expect(find.text('Ko Aung'), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('the list shows age, sign and the countdown, soonest first', (
      tester,
    ) async {
      await tester.runAsync(() async {
        await _people.add(name: 'Later', birth: DateTime(1990, 12, 25));
        await _people.add(
          name: 'Sooner',
          birth: DateTime(1990, 11, 4), // a Sunday
          celebrates: Celebrates.western,
        );
      });
      await tester.pumpWidget(_app(PeoplePage(today: DateTime(2026, 11, 1))));
      await _settle(tester);
      expect(find.text('35 years old · Garuda'), findsOneWidget);
      expect(find.text('in 3 days'), findsOneWidget);
      final sooner = tester.getTopLeft(find.text('Sooner')).dy;
      final later = tester.getTopLeft(find.text('Later')).dy;
      expect(sooner, lessThan(later));
      await tester.tap(find.text('Sooner'));
      await _settle(tester);
      expect(find.textContaining('person '), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('a person: sign, age, next birthdays; delete asks first', (
      tester,
    ) async {
      final id = (await tester.runAsync(
        () => _people.add(
          name: 'Daw Mya',
          birth: DateTime(1960, 3, 16), // a Wednesday
          relation: 'Mother',
        ),
      ))!;
      await tester.pumpWidget(
        _app(PersonPage(id: id, today: DateTime(2026, 11, 1))),
      );
      await _settle(tester);
      expect(find.text('Born on Wednesday'), findsOneWidget);
      expect(find.text('Tusked elephant · Mercury · Mother'), findsOneWidget);
      expect(find.text('66 years old'), findsOneWidget);
      expect(find.byKey(const ValueKey('person-next-western')), findsOneWidget);
      expect(find.byKey(const ValueKey('person-next-myanmar')), findsOneWidget);
      expect(find.text('Turns 67'), findsWidgets);

      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('person-delete')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.byKey(const ValueKey('person-delete')));
      await tester.pumpAndSettle();
      expect(find.text('Delete Daw Mya?'), findsOneWidget);
      await tester.tap(find.text('Delete').last);
      await _settle(tester);
      expect(await tester.runAsync(_people.all), isEmpty);
      await _unmount(tester);
    });

    testWidgets('day details lists the day\'s birthdays, nothing otherwise', (
      tester,
    ) async {
      await tester.runAsync(
        () => _people.add(
          name: 'Ko Ko',
          birth: DateTime(2000, 11, 20),
          celebrates: Celebrates.western,
        ),
      );
      await tester.pumpWidget(
        _app(
          SingleChildScrollView(
            child: Column(
              children: [
                BirthdayGroup(date: DateTime(2026, 11, 20)),
                BirthdayGroup(date: DateTime(2026, 11, 21)),
              ],
            ),
          ),
        ),
      );
      await _settle(tester);
      expect(find.text("Ko Ko's birthday"), findsOneWidget);
      expect(find.text('Turns 26'), findsOneWidget);
      await _unmount(tester);
    });
  });
}
