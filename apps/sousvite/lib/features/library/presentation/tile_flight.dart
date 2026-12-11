import 'dart:async';
import 'dart:ui' show lerpDouble;

import 'package:design_system/design_system.dart';
import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

/// A library tile picked up by a finger: a little larger, on a raised
/// card, by [lift] from 0 (resting in the grid) to 1 (held).
class const LiftedTile({
  /// How far it is lifted, from 0 to 1.
  required final double lift,

  /// The tile.
  required final Widget child,
  super.key,
}) extends StatelessWidget {
  /// How much larger a held tile is.
  static const double grow = 0.06;

  /// The held tile's shadow.
  static const double elevation = 8;

  @override
  Widget build(BuildContext context) {
    final lift = this.lift.clamp(0.0, 1.0);
    return Transform.scale(
      scale: 1 + grow * lift,
      child: Material(
        animationDuration: Duration.zero,
        elevation: elevation * lift,
        borderRadius: AppRadii.borderLg,
        color: context.colors.surfaceContainerHigh.withValues(alpha: lift),
        child: child,
      ),
    );
  }
}

/// Lifts [child] as it appears: what a finger drags.
class const LiftIn({
  /// The tile being picked up.
  required final Widget child,
  super.key,
}) extends StatelessWidget {
  static final _curve = SpringCurve(AppMotion.spatialFast);

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : _curve.duration,
    curve: _curve,
    builder: (context, lift, child) => LiftedTile(lift: lift, child: child!),
    child: child,
  );
}

/// Flies a tile above everything on the screen, from [from] to the point
/// [toCenter] gives, growing or shrinking to [endScale] of its size on the
/// way, and completes when it lands.
///
/// [toCenter] is asked every frame, so the flight follows a target that
/// moves, such as a folder sliding into its new place. [builder] draws
/// the tile at [from]'s size for a progress from 0 to 1, which springs a
/// little past 1 before it settles. Lands at once when the platform asks
/// for less motion.
Future<void> flyTile(
  BuildContext context, {
  required Rect from,
  required Offset Function() toCenter,
  required Widget Function(BuildContext context, double progress) builder,
  double endScale = 1,
}) {
  if (MediaQuery.disableAnimationsOf(context)) return Future.value();
  final landed = Completer<void>();
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _Flight(
      from: from,
      toCenter: toCenter,
      endScale: endScale,
      builder: builder,
      onLanded: () {
        entry
          ..remove()
          ..dispose();
        landed.complete();
      },
    ),
  );
  Overlay.of(context, rootOverlay: true).insert(entry);
  return landed.future;
}

class const _Flight({
  required final Rect from,
  required final Offset Function() toCenter,
  required final double endScale,
  required final Widget Function(BuildContext context, double progress) builder,
  required final VoidCallback onLanded,
}) extends StatefulWidget {
  @override
  State<_Flight> createState() => _FlightState();
}

class _FlightState()
    extends State<_Flight>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progress = AnimationController.unbounded(
    vsync: this,
  );

  @override
  void initState() {
    super.initState();
    unawaited(
      _progress
          .animateWith(SpringSimulation(AppMotion.spatialDefault, 0, 1, 0))
          .orCancel
          .then((_) => widget.onLanded(), onError: (_) {}),
    );
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _progress,
    builder: (context, _) {
      final t = _progress.value;
      final from = widget.from;
      final center = Offset.lerp(from.center, widget.toCenter(), t)!;
      return Positioned(
        left: center.dx - from.width / 2,
        top: center.dy - from.height / 2,
        width: from.width,
        height: from.height,
        child: IgnorePointer(
          child: Transform.scale(
            scale: lerpDouble(1, widget.endScale, t),
            child: widget.builder(context, t),
          ),
        ),
      );
    },
  );
}
