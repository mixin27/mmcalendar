import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

import 'year_planner_data.dart';
import 'year_planner_pdf.dart';
import 'year_planner_sheet.dart';

/// The Year planner sheet: paper and orientation, a preview of the page,
/// and Print, Share and Save.
Future<void> showYearPlannerSheet(
  BuildContext context, {
  required YearPlannerData data,
  required FileDeliveryPort delivery,
}) {
  final l10n = AppLocalizations.of(context)!;
  return showAppSheet<void>(
    context: context,
    title: l10n.yearPlanner,
    cancelLabel: l10n.close,
    useRootNavigator: true,
    builder: (_) => YearPlannerOptions(data: data, delivery: delivery),
  );
}

class YearPlannerOptions extends StatefulWidget {
  const YearPlannerOptions({
    super.key,
    required this.data,
    required this.delivery,
  });

  final YearPlannerData data;
  final FileDeliveryPort delivery;

  @override
  State<YearPlannerOptions> createState() => _YearPlannerOptionsState();
}

class _YearPlannerOptionsState extends State<YearPlannerOptions> {
  final _page = GlobalKey();
  var _paper = PlannerPaper.a4;
  var _landscape = false;
  var _busy = false;

  Future<void> _deliver(FileDestination destination) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      // The preview is laid out at the paper's size in points; painted at
      // dpi / 72 it is the print-size page.
      final boundary =
          _page.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: plannerDpi / 72);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (png == null) throw StateError('Could not paint the page');
      final file = await yearPlannerPdf(
        png.buffer.asUint8List(),
        year: widget.data.year,
        paper: _paper,
        landscape: _landscape,
      );
      await widget.delivery.deliver(file, destination: destination);
    } catch (_) {
      if (mounted) {
        context.showToast(l10n.yearPlannerFailed, kind: AppToastKind.error);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = _paper.size(landscape: _landscape);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.yearPlannerHint,
            style: TextStyle(
              fontSize: 13,
              color: context.tokens.secondaryLabel,
            ),
          ),
          const SizedBox(height: 12),
          AppSegmented<PlannerPaper>(
            key: const ValueKey('planner-paper'),
            segments: const {
              PlannerPaper.a4: 'A4',
              PlannerPaper.letter: 'Letter',
            },
            value: _paper,
            onChanged: (p) => setState(() => _paper = p),
          ),
          const SizedBox(height: 8),
          AppSegmented<bool>(
            key: const ValueKey('planner-orientation'),
            segments: {
              false: l10n.yearPlannerPortrait,
              true: l10n.yearPlannerLandscape,
            },
            value: _landscape,
            onChanged: (v) => setState(() => _landscape = v),
          ),
          const SizedBox(height: 14),
          Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * .45,
              ),
              child: AspectRatio(
                aspectRatio: size.aspectRatio,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: context.tokens.separator),
                  ),
                  child: FittedBox(
                    child: RepaintBoundary(
                      key: _page,
                      child: SizedBox.fromSize(
                        size: size,
                        child: YearPlannerSheet(
                          data: widget.data,
                          landscape: _landscape,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          AppButton(
            key: const ValueKey('planner-print'),
            label: l10n.yearPlannerPrint,
            icon: AppIcons.print,
            onPressed: _busy ? null : () => _deliver(FileDestination.print),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  key: const ValueKey('planner-share'),
                  label: l10n.share,
                  icon: AppIcons.share,
                  kind: AppButtonKind.tinted,
                  onPressed: _busy
                      ? null
                      : () => _deliver(FileDestination.share),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: AppButton(
                  key: const ValueKey('planner-save'),
                  label: l10n.save,
                  icon: AppIcons.download,
                  kind: AppButtonKind.tinted,
                  onPressed: _busy
                      ? null
                      : () => _deliver(FileDestination.save),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
