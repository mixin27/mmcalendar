import 'package:flutter/widgets.dart';
import 'package:shared_core/shared_core.dart';

import '../design/app_icons.dart';
import '../design/app_tokens.dart';
import '../design/components/app_lists.dart';

/// A "Count down on Home" switch for a holiday, event or person's page.
/// Shows nothing when the app has no [CountdownPinsPort].
class CountdownPinRow extends StatelessWidget {
  const CountdownPinRow({
    super.key,
    required this.kind,
    required this.ref,
    required this.title,
    this.subtitle,
    this.port,
  });

  final CountdownPinKind kind;
  final String ref;
  final String title;
  final String? subtitle;

  /// Defaults to the app's registered port.
  final CountdownPinsPort? port;

  @override
  Widget build(BuildContext context) {
    final pins = port ?? countdownPins;
    if (pins == null) return const SizedBox.shrink();
    return StreamBuilder<List<CountdownPin>>(
      stream: pins.watchPins(),
      builder: (context, snapshot) {
        final on = (snapshot.data ?? const []).any(
          (p) => p.kind == kind && p.ref == ref,
        );
        Future<void> set(bool v) =>
            v ? pins.pin(kind, ref) : pins.unpin(kind, ref);
        return AppRow(
          key: const ValueKey('countdown-pin'),
          icon: AppIcons.countdown,
          iconColor: context.tokens.accent,
          title: title,
          subtitle: subtitle,
          trailing: AppSwitch(
            value: on,
            onChanged: snapshot.hasData ? set : null,
          ),
          onTap: snapshot.hasData ? () => set(!on) : null,
        );
      },
    );
  }
}
