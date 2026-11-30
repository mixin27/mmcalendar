import 'package:material_ui/material_ui.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

import 'web_install.dart';

/// Installs the web app: the browser's prompt, or on iPhone and iPad the
/// Share › Add to Home Screen steps. True when it was installed.
Future<bool> installWebApp(BuildContext context) async {
  switch (WebInstall.kind) {
    case WebInstallKind.prompt:
      return WebInstall.prompt();
    case WebInstallKind.iosSteps:
      await _showIosSteps(context);
      return false;
    case WebInstallKind.none:
      return false;
  }
}

Future<void> _showIosSteps(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  final t = context.tokens;
  Widget step(int n, AppIconData icon, String text) => AppRow(
    leading: CircleAvatar(
      radius: 14,
      backgroundColor: t.accent,
      child: Text(
        '$n',
        style: TextStyle(color: t.onAccent, fontWeight: FontWeight.w700),
      ),
    ),
    title: text,
    trailing: AppIcon(icon, color: t.accent),
  );
  return showAppSheet<void>(
    context: context,
    title: l10n.installIosTitle,
    cancelLabel: l10n.cancel,
    useRootNavigator: true,
    builder: (_) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      child: AppGroup(
        children: [
          step(1, AppIcons.share, l10n.installIosStep1),
          step(2, AppIcons.add, l10n.installIosStep2),
        ],
      ),
    ),
  );
}

/// Settings › Install app, on the web while the app isn't installed.
class InstallAppRow extends StatefulWidget {
  const InstallAppRow({super.key});

  @override
  State<InstallAppRow> createState() => _InstallAppRowState();
}

class _InstallAppRowState extends State<InstallAppRow> {
  @override
  Widget build(BuildContext context) {
    if (WebInstall.kind == WebInstallKind.none) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    return AppRow(
      key: const ValueKey('settings-install-app'),
      icon: AppIcons.download,
      iconColor: const Color(0xFF1A2E55),
      title: l10n.installApp,
      subtitle: l10n.installAppSubtitle,
      chevron: true,
      onTap: () async {
        await installWebApp(context);
        if (mounted) setState(() {});
      },
    );
  }
}

const _offeredKey = 'web_install_offered';

/// Once, on the web: a toast offering to install the app, a little after
/// it opens. Not again once shown, whatever the answer.
Future<void> offerWebInstallOnce(
  BuildContext context,
  SharedPreferences preferences,
) async {
  if (preferences.getBool(_offeredKey) ?? false) return;
  if (WebInstall.kind == WebInstallKind.none) return;
  await preferences.setBool(_offeredKey, true);
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context)!;
  context.showToast(
    l10n.installBanner,
    actionLabel: l10n.installBannerAction,
    onAction: () => installWebApp(context),
    duration: const Duration(seconds: 10),
  );
}
