import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:home_widgets/home_widgets.dart';
import 'package:material_ui/material_ui.dart' hide WidgetState;
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

class _Repository implements WidgetRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A bloc that starts loaded with [config] and ignores events.
class _LoadedBloc extends WidgetBloc {
  _LoadedBloc(WidgetConfig config)
    : super(
        getWidgetData: GetWidgetData(_Repository()),
        updateWidget: UpdateWidget(_Repository()),
        configureWidget: ConfigureWidget(_Repository()),
        scheduleUpdates: ScheduleUpdates(_Repository()),
        repository: _Repository(),
      ) {
    emit(WidgetLoaded(config: config, isActive: true, isScheduled: true));
  }

  @override
  void add(WidgetEvent event) {}
}

void main() {
  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('home_widget'),
          (_) async => null,
        );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    required String language,
    bool englishWesternDates = false,
  }) async {
    final router = GoRouter(
      initialLocation: '${RoutePaths.settings}/${RoutePaths.widgets}',
      routes: [
        GoRoute(
          path: '${RoutePaths.settings}/${RoutePaths.widgets}',
          builder: (_, _) => BlocProvider<WidgetBloc>(
            create: (_) => _LoadedBloc(
              const WidgetConfig.defaults().copyWith(language: language),
            ),
            child: const WidgetSettingsPage(),
          ),
        ),
        GoRoute(
          path: '${RoutePaths.settings}/${RoutePaths.displayPreferences}',
          builder: (_, _) => const Text('display preferences'),
        ),
      ],
    );
    await tester.pumpWidget(
      CalendarLanguageScope(
        language: Language.fromCode(language),
        englishWesternDates: englishWesternDates,
        child: MaterialApp.router(
          theme: AppTheme.lightTheme(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  final row = find.byKey(const ValueKey('widget-english-dates'));

  testWidgets('Myanmar widgets show the English dates setting and open it', (
    tester,
  ) async {
    final today = DateTime.now();
    await pump(tester, language: 'my', englishWesternDates: true);
    await tester.scrollUntilVisible(row, 200);
    expect(
      find.descendant(of: row, matching: find.textContaining('${today.day} ')),
      findsOneWidget,
    );

    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(find.text('display preferences'), findsOneWidget);
  });

  testWidgets('English widgets have nothing to switch', (tester) async {
    await pump(tester, language: 'en');
    expect(row, findsNothing);
  });
}
