import 'package:flutter/widgets.dart';
import 'package:hugeicons/hugeicons.dart';

/// An icon's drawing, as on the phone (`AppIconData`).
typedef WatchIconData = List<List<dynamic>>;

/// The watch's icons, as on the phone (`AppIcons`): Hugeicons'
/// stroke-rounded set, with a few outlines filled where filled means
/// something.
abstract final class WatchIcons {
  static const WatchIconData globe = HugeIcons.strokeRoundedGlobe02;
  static const WatchIconData moon = HugeIcons.strokeRoundedMoon02;
  static const WatchIconData circle = HugeIcons.strokeRoundedCircle;
  static const WatchIconData event = HugeIcons.strokeRoundedCalendar03;
  static const WatchIconData sparkles = HugeIcons.strokeRoundedSparkles;
  static const WatchIconData checkCircle =
      HugeIcons.strokeRoundedCheckmarkCircle02;
  static const WatchIconData checkCircleFilled =
      HugeIcons.strokeRoundedCheckmarkCircle02;
  static const WatchIconData error = HugeIcons.strokeRoundedAlertCircle;
  static const WatchIconData birthday = HugeIcons.strokeRoundedBirthdayCake;
  static const WatchIconData sunrise = HugeIcons.strokeRoundedSunrise;
  static const WatchIconData lent = HugeIcons.strokeRoundedLeaf01;
  static const WatchIconData location = HugeIcons.strokeRoundedLocation01;
  static final WatchIconData starFilled = _filled(HugeIcons.strokeRoundedStar);
  static final WatchIconData circleFilled = _filled(
    HugeIcons.strokeRoundedCircle,
  );
}

WatchIconData _filled(WatchIconData icon) => [
  for (final element in icon)
    [
      element[0],
      {...(element[1] as Map<String, dynamic>), 'fill': 'currentColor'},
    ],
];

/// Draws a [WatchIconData]; size and colour default to the [IconTheme].
class WatchIcon extends StatelessWidget {
  const WatchIcon(this.icon, {super.key, this.size, this.color});

  final WatchIconData icon;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: HugeIcon(
      icon: icon,
      size: size ?? IconTheme.of(context).size ?? 24,
      color: color,
    ),
  );
}
