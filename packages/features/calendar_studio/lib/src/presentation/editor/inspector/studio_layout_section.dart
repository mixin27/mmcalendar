import 'dart:math' as math;
import 'package:shared_ui_kit/shared_ui_kit.dart';

import 'package:material_ui/material_ui.dart';

import '../../../models/calendar_studio_document.dart';
import 'studio_inspector_controls.dart';
import 'studio_inspector_host.dart';
import '../../calendar_studio_strings.dart';

/// Position, size, rotation and layer settings, shared by every block.
class StudioLayoutSection extends StatelessWidget {
  const StudioLayoutSection({
    required this.block,
    required this.host,
    super.key,
  });
  final CalendarStudioBlock block;
  final StudioInspectorHost host;

  @override
  Widget build(BuildContext context) {
    final w = host.designSize.width;
    final h = host.designSize.height;
    final b = block.bounds;
    void bounds(double left, double top, double width, double height) =>
        host.update(
          block.copyWith(
            bounds: b.copyWith(
              width: width.clamp(4 / w, 1),
              height: height.clamp(4 / h, 1),
              left: left.clamp(0, 1 - width.clamp(4 / w, 1)),
              top: top.clamp(0, 1 - height.clamp(4 / h, 1)),
            ),
          ),
        );
    final apply = host.applyToAllPages;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StudioSection(
          title: StudioStrings.positionAndSize,
          children: [
            StudioStepper(
              label: 'X',
              unit: 'px',
              value: b.left * w,
              max: w,
              onChanged: (v) => bounds(v / w, b.top, b.width, b.height),
            ),
            StudioStepper(
              label: 'Y',
              unit: 'px',
              value: b.top * h,
              max: h,
              onChanged: (v) => bounds(b.left, v / h, b.width, b.height),
            ),
            StudioStepper(
              label: StudioStrings.width,
              unit: 'px',
              value: b.width * w,
              min: 4,
              max: w,
              onChanged: (v) => bounds(b.left, b.top, v / w, b.height),
            ),
            StudioStepper(
              label: StudioStrings.height,
              unit: 'px',
              value: b.height * h,
              min: 4,
              max: h,
              onChanged: (v) => bounds(b.left, b.top, b.width, v / h),
            ),
            StudioStepper(
              label: StudioStrings.rotation,
              unit: '°',
              value: block.rotation * 180 / math.pi,
              min: -180,
              max: 180,
              step: 5,
              onChanged: (v) =>
                  host.update(block.copyWith(rotation: v * math.pi / 180)),
            ),
          ],
        ),
        StudioSection(
          title: StudioStrings.layer,
          children: [
            StudioSwitch(
              label: StudioStrings.lockLayer,
              value: block.locked,
              onChanged: (v) => host.update(block.copyWith(locked: v)),
            ),
            StudioSwitch(
              label: StudioStrings.visible,
              value: block.visible,
              onChanged: (v) => host.update(block.copyWith(visible: v)),
            ),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => host.controller.moveSelectedLayer(1),
                    icon: const AppIcon(AppIcons.bringFront),
                    label: const Text(StudioStrings.forward),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => host.controller.moveSelectedLayer(-1),
                    icon: const AppIcon(AppIcons.sendBack),
                    label: const Text(StudioStrings.back),
                  ),
                ),
              ],
            ),
            if (apply != null) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                key: const ValueKey('studio-apply-layout-all'),
                onPressed: () => apply(block, layout: true),
                icon: const AppIcon(AppIcons.selectMany),
                label: const Text(StudioStrings.applyLayoutAll),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
