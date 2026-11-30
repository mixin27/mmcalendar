import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:settings/settings.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

Future<BuildContext> _pump(WidgetTester tester, Widget child) async {
  late BuildContext context;
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.build(
        style: AppStyle.clear,
        colorScheme: AppColorSchemes.modernLight,
      ),
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Scaffold(
        body: Builder(
          builder: (c) {
            context = c;
            return ListView(children: [child]);
          },
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return context;
}

void main() {
  tearDown(() {
    WebInstall.debugKind = null;
    WebInstall.debugPrompt = null;
  });

  testWidgets('the Install app row hides when there is nothing to offer', (
    tester,
  ) async {
    WebInstall.debugKind = WebInstallKind.none;
    await _pump(tester, const InstallAppRow());
    expect(find.text('Install app'), findsNothing);
  });

  testWidgets('the Install app row shows the browser prompt', (tester) async {
    var prompted = 0;
    WebInstall.debugKind = WebInstallKind.prompt;
    WebInstall.debugPrompt = () async {
      prompted++;
      return true;
    };
    await _pump(tester, const InstallAppRow());

    await tester.tap(find.text('Install app'));
    await tester.pumpAndSettle();
    expect(prompted, 1);
  });

  testWidgets('on iPhone Safari it shows the Add to Home Screen steps', (
    tester,
  ) async {
    WebInstall.debugKind = WebInstallKind.iosSteps;
    await _pump(tester, const InstallAppRow());

    await tester.tap(find.text('Install app'));
    await tester.pumpAndSettle();
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(find.text(l10n.installIosTitle), findsOneWidget);
    expect(find.text(l10n.installIosStep1), findsOneWidget);
    expect(find.text(l10n.installIosStep2), findsOneWidget);
  });

  testWidgets('the install toast is offered only once', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    WebInstall.debugKind = WebInstallKind.prompt;
    final l10n = lookupAppLocalizations(const Locale('en'));
    final context = await _pump(tester, const SizedBox());

    await offerWebInstallOnce(context, prefs);
    await tester.pump();
    expect(find.text(l10n.installBanner), findsOneWidget);
    expect(find.text(l10n.installBannerAction), findsOneWidget);
    expect(prefs.getBool('web_install_offered'), isTrue);

    // A second call shows no second toast.
    await offerWebInstallOnce(context, prefs);
    await tester.pump();
    expect(find.text(l10n.installBanner), findsOneWidget);
    // Let the toast's timer run out.
    await tester.pump(const Duration(seconds: 30));
  });

  testWidgets('no toast where the app can\'t be installed', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    WebInstall.debugKind = WebInstallKind.none;
    final context = await _pump(tester, const SizedBox());

    await offerWebInstallOnce(context, prefs);
    await tester.pump();
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(find.text(l10n.installBanner), findsNothing);
    // Still offered later, once the browser can install it.
    expect(prefs.getBool('web_install_offered'), isNull);
  });
}
