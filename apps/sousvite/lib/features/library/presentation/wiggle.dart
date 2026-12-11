import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Rocks [child] gently from side to side while [active], like an icon on
/// a phone's home screen while it is being arranged.
///
/// Tiles given different [phase]s rock out of step with each other, so a
/// grid of them looks alive rather than marching. Stops at rest when
/// [active] turns off, and stays still when the platform asks for less
/// motion.
class const Wiggle({
  /// Whether to rock.
  required final bool active,

  /// What rocks.
  required final Widget child,

  /// Where in the rock this one starts, from 0 to 1.
  final double phase = 0,
  super.key,
}) extends StatefulWidget {
  /// How far it tips each way, in radians: about 1.5 degrees.
  static const double angle = 1.5 * math.pi / 180;

  /// One swing from one side to the other.
  static const Duration swing = Duration(milliseconds: 130);

  @override
  State<Wiggle> createState() => _WiggleState();
}

class _WiggleState() extends State<Wiggle> with SingleTickerProviderStateMixin {
  /// 0 tips left, 1 tips right, and 0.5 is upright.
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Wiggle.swing,
    value: _rest,
  );

  static const double _rest = 0.5;

  bool _rocking = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _update();
  }

  @override
  void didUpdateWidget(Wiggle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active != widget.active) _update();
  }

  void _update() {
    final rock = widget.active && !MediaQuery.disableAnimationsOf(context);
    if (rock == _rocking) return;
    _rocking = rock;
    if (rock) {
      _controller
        ..value = widget.phase.clamp(0, 1)
        ..repeat(reverse: true);
    } else {
      _controller.animateTo(_rest);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    builder: (context, child) => Transform.rotate(
      angle:
          Wiggle.angle *
          (Curves.easeInOut.transform(_controller.value) * 2 - 1),
      child: child,
    ),
    child: widget.child,
  );
}
