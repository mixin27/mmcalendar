import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:myanmar_calendar_wear/ambient_mode/ambient_mode.dart';
import 'package:myanmar_calendar_wear/app/view/app.dart';
import 'package:myanmar_calendar_wear/features/home/watch_home.dart';
import 'package:myanmar_calendar_wear/settings/watch_settings.dart';
import 'package:myanmar_calendar_wear/watch_payload/watch_payload_writer.dart';

import '../../helpers/helpers.dart';

void main() {
  // A Full Moon Sabbath: Thadingyut full moon, 6 October 2025.
  DateTime now() => DateTime(2025, 10, 6, 9);

  Future<WatchSettings> pump(
    WidgetTester tester, {
    Language language = Language.english,
    Map<String, Object> extra = const {},
  }) async {
    // The large round emulator: 454 px at density 2.
    tester.view.physicalSize = const Size(454, 454);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final settings = await testSettings(language: language, extra: extra);
    await tester.pumpWidget(App(settings, now: now));
    await tester.pumpAndSettle();
    return settings;
  }

  /// Swipes up to the Coming up page, after the day pages.
  Future<void> toComingUp(WidgetTester tester) async {
    for (var i = 0; i < WatchHome.dayPages; i++) {
      await tester.fling(
        find.byKey(const ValueKey('watch-pages')),
        const Offset(0, -150),
        1500,
      );
      await tester.pumpAndSettle();
    }
  }

  setUp(() => AmbientModeListener.instance.value = false);

  testWidgets('today first: the full moon, Sabbath and the holiday', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Full Moon'), findsOneWidget);
    expect(find.textContaining('Thadingyut'), findsWidgets);
    expect(find.text('Sabbath'), findsOneWidget);
    expect(find.text('Monday, 6 October 2025'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('swipe up for tomorrow', (tester) async {
    await pump(tester);
    await tester.fling(
      find.byKey(const ValueKey('watch-pages')),
      const Offset(0, -150),
      1500,
    );
    await tester.pumpAndSettle();
    expect(find.text('Tomorrow'), findsOneWidget);
    expect(find.text('Tuesday, 7 October 2025'), findsOneWidget);
  });

  testWidgets('tap a day for its astrology', (tester) async {
    await pump(tester);
    await tester.tap(find.byKey(const ValueKey('watch-day-0')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('watch-day-detail')), findsOneWidget);
    expect(find.text('Astrology'), findsOneWidget);
    expect(find.text('Nagahle'), findsOneWidget);
  });

  testWidgets('every list shows a scroll bar (Wear app quality)', (
    tester,
  ) async {
    const indicator = ValueKey('watch-scroll-indicator');
    await pump(tester);
    await tester.tap(find.byKey(const ValueKey('watch-day-0')));
    await tester.pumpAndSettle();
    expect(find.byKey(indicator), findsOneWidget);
    Navigator.of(
      tester.element(find.byKey(const ValueKey('watch-day-detail'))),
    ).pop();
    await tester.pumpAndSettle();

    await toComingUp(tester);
    expect(find.byKey(indicator), findsOneWidget);
    await tester.dragUntilVisible(
      find.byKey(const ValueKey('watch-language')),
      find.byKey(const ValueKey('watch-coming-up')),
      const Offset(0, -100),
    );
    await tester.tap(find.byKey(const ValueKey('watch-language')));
    await tester.pumpAndSettle();
    expect(find.byKey(indicator), findsOneWidget);
  });

  testWidgets('Coming up lists the next days, with countdowns', (tester) async {
    await pump(tester);
    await toComingUp(tester);
    expect(find.text('Coming up'), findsOneWidget);
    expect(find.textContaining('in '), findsWidgets);
  });

  testWidgets('speaks Myanmar for a Myanmar calendar', (tester) async {
    await pump(tester, language: Language.myanmar);
    expect(find.text('ယနေ့'), findsOneWidget);
    expect(find.text('ဥပုသ်'), findsOneWidget);
    expect(find.textContaining('သီတင်းကျွတ်'), findsWidgets);
  });

  testWidgets('changing the language saves it and rewrites the payload', (
    tester,
  ) async {
    final settings = await pump(tester);
    await toComingUp(tester);
    await tester.dragUntilVisible(
      find.byKey(const ValueKey('watch-language')),
      find.byKey(const ValueKey('watch-coming-up')),
      const Offset(0, -100),
    );
    await tester.tap(find.byKey(const ValueKey('watch-language')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('မြန်မာ'));
    await tester.pumpAndSettle();

    expect(settings.preferences.getString('language'), 'my');
    expect(WatchSettings.languageOf(settings.preferences), Language.myanmar);
    expect(WatchPayloadWriter(settings.preferences).read()?['lang'], 'my');
  });

  /// What the phone sent: Yangon, and a birthday tomorrow.
  final phone = {
    WatchSettings.phoneSyncKey: jsonEncode({
      'v': 1,
      'city': 'yangon',
      'bd': [
        {'d': '2025-10-07', 'n': 'Ma Hla', 'a': 30},
      ],
    }),
  };

  testWidgets('today ends Lent; sunrise once the phone sends a city', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('Lent ends today'), findsOneWidget);
    expect(find.byKey(const ValueKey('watch-sun')), findsNothing);
  });

  testWidgets('sunrise and birthdays from the phone', (tester) async {
    await pump(tester, extra: phone);
    expect(find.byKey(const ValueKey('watch-sun')), findsOneWidget);
    expect(find.textContaining('Sunrise '), findsOneWidget);
    await tester.fling(
      find.byKey(const ValueKey('watch-pages')),
      const Offset(0, -150),
      1500,
    );
    await tester.pumpAndSettle();
    expect(find.text('Tomorrow'), findsOneWidget);
    expect(find.text("Ma Hla's birthday · Turns 30"), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Coming up lists the birthday and the city', (tester) async {
    await pump(tester, extra: phone);
    await toComingUp(tester);
    expect(find.text("Ma Hla's birthday"), findsOneWidget);
    await tester.dragUntilVisible(
      find.byKey(const ValueKey('watch-city')),
      find.byKey(const ValueKey('watch-coming-up')),
      const Offset(0, -100),
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('watch-city')),
        matching: find.text('Yangon'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('picking a city on the watch saves it over the phone\'s', (
    tester,
  ) async {
    final settings = await pump(tester, extra: phone);
    await toComingUp(tester);
    await tester.dragUntilVisible(
      find.byKey(const ValueKey('watch-city')),
      find.byKey(const ValueKey('watch-coming-up')),
      const Offset(0, -100),
    );
    await tester.ensureVisible(find.byKey(const ValueKey('watch-city')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('watch-city')));
    await tester.pumpAndSettle();
    expect(find.text('Same as phone (Yangon)'), findsOneWidget);
    await tester.dragUntilVisible(
      find.byKey(const ValueKey('watch-city-mandalay')),
      find.byKey(const ValueKey('watch-cities')),
      const Offset(0, -100),
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('watch-city-mandalay')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('watch-city-mandalay')));
    await tester.pumpAndSettle();

    expect(settings.preferences.getString('sky_city'), 'mandalay');
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('watch-city')),
        matching: find.text('Mandalay'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('ambient mode shows only today, dimmed', (tester) async {
    await pump(tester);
    expect(find.byKey(const ValueKey('watch-ambient')), findsNothing);

    await simulatePlatformCall('ambient_mode', 'onEnterAmbient');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('watch-ambient')), findsOneWidget);

    await simulatePlatformCall('ambient_mode', 'onExitAmbient');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('watch-ambient')), findsNothing);
  });
}
