import 'package:calendar_studio/calendar_studio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Fails the first [failures] reads, as a browser whose database won't open.
class _FailingStore implements CalendarStudioProjectStore {
  _FailingStore(this.failures);
  int failures;

  @override
  Future<List<CalendarStudioProject>> list() async {
    if (failures > 0) {
      failures--;
      throw StateError('database failed to open');
    }
    return const [];
  }

  @override
  Future<void> delete(String id) async {}
  @override
  Future<CalendarStudioProject?> load(String id) async => null;
  @override
  Future<void> save(CalendarStudioProject project) async {}
}

void main() {
  testWidgets('a failed load shows Try again instead of loading forever', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(402, 874)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = _FailingStore(1);
    await tester.pumpWidget(
      MaterialApp(
        home: CalendarStudioWorkspace(
          configuration: CalendarStudioConfiguration(projects: store),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text("Couldn't open your calendars"), findsOneWidget);
    // The failure is reported, not swallowed.
    expect(tester.takeException(), isA<StateError>());

    await tester.tap(find.byKey(const ValueKey('studio-retry-load')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text("Couldn't open your calendars"), findsNothing);
    expect(store.failures, 0);
  });
}
