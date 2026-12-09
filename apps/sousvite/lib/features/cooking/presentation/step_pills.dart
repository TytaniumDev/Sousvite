import 'dart:math' as math;

import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

/// One pill per step across the top of cooking mode (DESIGN_SYSTEM.md
/// §10.3). Steps you've done are filled, the step you're on is filled and
/// grows wide and tall, and the rest wait in a quiet track.
///
/// The pills follow [pages] as it moves, so while you swipe, the step
/// you're leaving shrinks and the one you're heading to fills in and grows
/// with your finger, and they settle with the pager's spring. They repaint
/// without rebuilding anything. The header already says the step number,
/// so screen readers skip them.
class const StepPills({
  /// The pager the steps are in.
  required final PageController pages,

  /// How many steps there are.
  required final int stepCount,
  super.key,
}) extends StatelessWidget {
  /// The height of the current step's pill, and so of the row.
  static const double height = 10;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        child: CustomPaint(
          size: const Size.fromHeight(height),
          painter: _PillsPainter(
            pages: pages,
            stepCount: stepCount,
            filled: colors.primary,
            track: colors.surfaceContainerHighest,
          ),
        ),
      ),
    );
  }
}

class _PillsPainter({
  required final PageController pages,
  required final int stepCount,
  required final Color filled,
  required final Color track,
}) extends CustomPainter {
  this : super(repaint: pages);

  /// How much wider and taller the current pill is than the rest.
  static const _grow = 2.0;
  static const _restHeight = 6.0;
  static const double _gap = AppSpacing.space1;

  /// Where the pager is, in steps: 1.5 is halfway from the second step to
  /// the third.
  double get _position {
    if (pages.hasClients && pages.position.haveDimensions) {
      return pages.page ?? pages.initialPage.toDouble();
    }
    return pages.initialPage.toDouble();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final position = _position;
    // 1 on the step you're on, falling to 0 a step away.
    double nearness(int i) => math.max(0, 1 - (position - i).abs());
    final weights = [
      for (var i = 0; i < stepCount; i++) 1 + _grow * nearness(i),
    ];
    final total = weights.fold<double>(0, (sum, w) => sum + w);
    final unit = (size.width - _gap * (stepCount - 1)) / total;
    final trackPaint = Paint()..color = track;
    final fillPaint = Paint()..color = filled;
    var left = 0.0;
    for (var i = 0; i < stepCount; i++) {
      final width = weights[i] * unit;
      final height =
          _restHeight + (StepPills.height - _restHeight) * nearness(i);
      final pill = Rect.fromLTWH(
        left,
        (size.height - height) / 2,
        width,
        height,
      );
      final shape = RRect.fromRectAndRadius(pill, Radius.circular(height / 2));
      // How much of this pill is filled: all of it once you reach it,
      // filling from its start as you swipe toward it.
      final fill = (position - i + 1).clamp(0.0, 1.0);
      if (fill < 1) canvas.drawRRect(shape, trackPaint);
      if (fill > 0) {
        canvas
          ..save()
          ..clipRect(
            Rect.fromLTWH(pill.left, pill.top, pill.width * fill, height),
          )
          ..drawRRect(shape, fillPaint)
          ..restore();
      }
      left += width + _gap;
    }
  }

  @override
  bool shouldRepaint(_PillsPainter old) =>
      old.pages != pages ||
      old.stepCount != stepCount ||
      old.filled != filled ||
      old.track != track;
}
