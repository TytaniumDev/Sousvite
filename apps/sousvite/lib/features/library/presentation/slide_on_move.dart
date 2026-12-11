import 'package:design_system/design_system.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

/// Slides [child] from where it was to where it is when the layout moves
/// it, such as when a tile before it in a grid goes away.
///
/// Positions are measured within the enclosing scroll view's content, so
/// scrolling moves nothing. Give it a `GlobalKey` when it can move to
/// another row of a grid, so it is moved rather than built anew and
/// remembers where it was. A [SlideOnMove] that is built anew just appears.
///
/// Hit testing follows the slide, so a tile can be tapped where it shows.
class const SlideOnMove({
  /// What slides.
  required final Widget child,
  super.key,
}) extends StatefulWidget {
  @override
  State<SlideOnMove> createState() => _SlideOnMoveState();
}

class _SlideOnMoveState()
    extends State<SlideOnMove>
    with SingleTickerProviderStateMixin {
  /// Runs from 0 (at the old place) to 1 (at the new one).
  late final AnimationController _progress = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );

  @override
  void initState() {
    super.initState();
    _checkAfterFrame();
  }

  /// Checks for a move after every frame the app draws, for as long as
  /// this is in the tree. Adds no frames of its own.
  void _checkAfterFrame() =>
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final box = context.findRenderObject();
        if (box is RenderSlideOnMove) box.checkForMove();
        _checkAfterFrame();
      });

  void _slide() {
    if (!mounted) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _progress.value = 1;
      return;
    }
    _progress
      ..value = 0
      ..animateWith(SpringSimulation(AppMotion.spatialDefault, 0, 1, 0));
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _SlideOnMoveBox(
    scrollable: Scrollable.maybeOf(context),
    progress: _progress,
    onMoved: _slide,
    child: widget.child,
  );
}

class const _SlideOnMoveBox({
  required final ScrollableState? scrollable,
  required final Animation<double> progress,
  required final VoidCallback onMoved,
  required Widget super.child,
}) extends SingleChildRenderObjectWidget {
  @override
  RenderSlideOnMove createRenderObject(BuildContext context) =>
      RenderSlideOnMove(
        scrollable: scrollable,
        progress: progress,
        onMoved: onMoved,
      );

  @override
  void updateRenderObject(
    BuildContext context,
    RenderSlideOnMove renderObject,
  ) => renderObject
    ..scrollable = scrollable
    ..progress = progress
    ..onMoved = onMoved;
}

/// Paints its child shifted from where it was laid out by the part of a
/// move that [progress] hasn't covered yet.
///
/// Noticing a move while painting lets the first frame after it already
/// show the child at its old place; the animation starts after the frame.
class RenderSlideOnMove({
  /// The scroll view whose content the position is measured in, or null
  /// to measure on the screen.
  required var ScrollableState? scrollable,

  /// Runs from 0 to 1 over a slide.
  required Animation<double> progress,

  /// Called after the frame in which a move is noticed, to run [progress]
  /// from 0.
  required var VoidCallback onMoved,
}) extends RenderProxyBox {
  Animation<double> _progress = progress;

  /// Where the child was laid out last frame, in scroll content
  /// coordinates. Null before the first paint.
  Offset? _lastPosition;

  /// The shift at the start of the current slide.
  Offset _from = Offset.zero;

  /// Whether a move was noticed this frame and [progress] still holds the
  /// last slide's value.
  bool _restarting = false;

  /// Runs from 0 to 1 over a slide.
  Animation<double> get progress => _progress;
  set progress(Animation<double> value) {
    if (identical(value, _progress)) return;
    if (attached) _progress.removeListener(markNeedsPaint);
    _progress = value;
    if (attached) _progress.addListener(markNeedsPaint);
    markNeedsPaint();
  }

  /// How far the child is painted from where it was laid out.
  Offset get translation => _restarting ? _from : _from * (1 - _progress.value);

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _progress.addListener(markNeedsPaint);
  }

  @override
  void detach() {
    _progress.removeListener(markNeedsPaint);
    super.detach();
  }

  Offset _contentPosition() {
    final scrollable = this.scrollable;
    final viewport = scrollable?.context.findRenderObject();
    if (scrollable == null || viewport is! RenderBox || !viewport.attached) {
      return localToGlobal(Offset.zero);
    }
    final pixels = scrollable.position.hasPixels
        ? scrollable.position.pixels
        : 0.0;
    final scrolled = switch (scrollable.axisDirection) {
      .down || .up => Offset(0, pixels),
      .left || .right => Offset(pixels, 0),
    };
    return localToGlobal(Offset.zero, ancestor: viewport) + scrolled;
  }

  /// Measures where the child is laid out, and if it moved since last
  /// time, sets up a slide from where it shows now. Returns whether it
  /// moved.
  bool _noticeMove() {
    final position = _contentPosition();
    final last = _lastPosition;
    _lastPosition = position;
    if (last == null || (last - position).distance <= 0.5) return false;
    _from = translation + last - position;
    return true;
  }

  /// Catches a move that happened without this box being painted, such as
  /// its row of a list shifting whole, and slides from there. Call it
  /// after each frame.
  void checkForMove() {
    if (!attached || !_noticeMove()) return;
    _restarting = false;
    onMoved();
    markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    // Most moves relayout the parent, which repaints this box: noticing
    // them here shows the first frame at the old place already.
    if (_noticeMove()) {
      _restarting = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _restarting = false;
        onMoved();
      });
    }
    super.paint(context, offset + translation);
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) =>
      result.addWithPaintOffset(
        offset: translation,
        position: position,
        hitTest: (result, position) =>
            super.hitTest(result, position: position),
      );

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    final shift = translation;
    transform.translateByDouble(shift.dx, shift.dy, 0, 1);
  }
}
