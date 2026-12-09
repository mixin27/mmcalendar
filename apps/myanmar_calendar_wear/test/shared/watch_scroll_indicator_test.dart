import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_wear/shared/watch_scroll_indicator.dart';

void main() {
  Future<void> pump(WidgetTester tester, int rows) async {
    tester.view.physicalSize = const Size(454, 454);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: WatchScrollIndicator(
          child: ListView(
            key: const ValueKey('list'),
            children: [
              for (var i = 0; i < rows; i++)
                SizedBox(height: 40, child: Text('Row $i')),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  ScrollIndicatorPainter painter(WidgetTester tester) =>
      tester
              .widget<CustomPaint>(
                find.byKey(const ValueKey('watch-scroll-indicator')),
              )
              .painter!
          as ScrollIndicatorPainter;

  testWidgets('shows an arc when the list scrolls, and follows it', (
    tester,
  ) async {
    await pump(tester, 20);
    final indicator = find.byKey(const ValueKey('watch-scroll-indicator'));
    expect(indicator, findsOneWidget);
    expect(painter(tester).round, isTrue);
    expect(painter(tester).offset, 0);
    expect(painter(tester).fraction, lessThan(1));

    // Bright while the finger moves the list.
    final gesture = await tester.startGesture(
      tester.getCenter(find.byKey(const ValueKey('list'))),
    );
    await gesture.moveBy(const Offset(0, -100));
    await gesture.moveBy(const Offset(0, -100));
    await tester.pump();
    await tester.pump();
    expect(painter(tester).offset, greaterThan(0));
    expect(painter(tester).active, isTrue);

    // Dimmer at rest.
    await gesture.up();
    await tester.pumpAndSettle();
    expect(painter(tester).active, isFalse);
  });

  testWidgets('hides when everything fits', (tester) async {
    await pump(tester, 2);
    expect(find.byKey(const ValueKey('watch-scroll-indicator')), findsNothing);
  });
}
