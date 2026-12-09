import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:myanmar_calendar_wear/app/watch_colors.dart';
import 'package:myanmar_calendar_wear/shared/watch_shape.dart';

/// The scroll bar a Wear OS list must show (Wear app quality: "Show the
/// scrollbar"). On a round screen it is an arc along the right edge, like
/// the system's position indicator; on a square one, a bar.
///
/// It shows while the list can scroll: bright while it moves, dimmer at
/// rest, and not at all when everything fits.
class WatchScrollIndicator extends StatefulWidget {
  const WatchScrollIndicator({required this.child, super.key});

  /// The scrollable (a ListView) to follow.
  final Widget child;

  /// The track's sweep on a round screen.
  static const sweep = math.pi / 4;

  @override
  State<WatchScrollIndicator> createState() => _WatchScrollIndicatorState();
}

class _WatchScrollIndicatorState extends State<WatchScrollIndicator> {
  ScrollMetrics? _metrics;
  bool _scrolling = false;

  bool _onMetrics(ScrollMetricsNotification n) {
    if (n.depth == 0) _update(n.metrics);
    return false;
  }

  bool _onScroll(ScrollNotification n) {
    if (n.depth != 0) return false;
    _update(n.metrics);
    final scrolling = switch (n) {
      ScrollStartNotification() || ScrollUpdateNotification() => true,
      ScrollEndNotification() => false,
      _ => _scrolling,
    };
    if (scrolling != _scrolling) setState(() => _scrolling = scrolling);
    return false;
  }

  void _update(ScrollMetrics m) {
    if (m.axis != Axis.vertical || !m.hasContentDimensions) return;
    final old = _metrics;
    if (old != null &&
        old.pixels == m.pixels &&
        old.maxScrollExtent == m.maxScrollExtent &&
        old.viewportDimension == m.viewportDimension) {
      return;
    }
    // Metrics arrive during layout; paint them on the next frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _metrics = m);
    });
  }

  @override
  Widget build(BuildContext context) {
    final metrics = _metrics;
    final visible = metrics != null && metrics.maxScrollExtent > 0;
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: _onMetrics,
      child: NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: Stack(
          children: [
            widget.child,
            if (visible)
              Positioned.fill(
                child: IgnorePointer(
                  child: ExcludeSemantics(
                    child: WatchShape(
                      builder: (context, shape, _) => CustomPaint(
                        key: const ValueKey('watch-scroll-indicator'),
                        painter: ScrollIndicatorPainter(
                          fraction: _fraction(metrics),
                          offset: _offset(metrics),
                          round: shape == WearShape.round,
                          active: _scrolling,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// How much of the list is on screen, 0–1.
  static double _fraction(ScrollMetrics m) {
    final total = m.maxScrollExtent - m.minScrollExtent + m.viewportDimension;
    return (m.viewportDimension / total).clamp(0.15, 1.0);
  }

  /// How far down the list is scrolled, 0–1.
  static double _offset(ScrollMetrics m) {
    final range = m.maxScrollExtent - m.minScrollExtent;
    if (range <= 0) return 0;
    return ((m.pixels - m.minScrollExtent) / range).clamp(0.0, 1.0);
  }
}

/// Draws the track and the thumb.
@visibleForTesting
class ScrollIndicatorPainter extends CustomPainter {
  ScrollIndicatorPainter({
    required this.fraction,
    required this.offset,
    required this.round,
    required this.active,
  });

  final double fraction;
  final double offset;
  final bool round;
  final bool active;

  static const _width = 4.0;
  static const _inset = 5.0;

  @override
  void paint(Canvas canvas, Size size) {
    final track = Paint()
      ..color = WatchColors.surface
      ..strokeWidth = _width
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final thumb = Paint()
      ..color = active ? WatchColors.label : WatchColors.secondary
      ..strokeWidth = _width
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    if (round) {
      const sweep = WatchScrollIndicator.sweep;
      final radius = math.min(size.width, size.height) / 2 - _inset;
      final rect = Rect.fromCircle(
        center: size.center(Offset.zero),
        radius: radius,
      );
      // Angles grow clockwise from three o'clock; the track runs from
      // above the right edge to below it, so its start is the list's top.
      const start = -sweep / 2;
      canvas.drawArc(rect, start, sweep, false, track);
      final thumbSweep = sweep * fraction;
      canvas.drawArc(
        rect,
        start + (sweep - thumbSweep) * offset,
        thumbSweep,
        false,
        thumb,
      );
    } else {
      final x = size.width - _inset;
      final top = size.height * 0.3;
      final length = size.height * 0.4;
      canvas.drawLine(Offset(x, top), Offset(x, top + length), track);
      final thumbLength = length * fraction;
      final y = top + (length - thumbLength) * offset;
      canvas.drawLine(Offset(x, y), Offset(x, y + thumbLength), thumb);
    }
  }

  @override
  bool shouldRepaint(ScrollIndicatorPainter old) =>
      old.fraction != fraction ||
      old.offset != offset ||
      old.round != round ||
      old.active != active;
}
