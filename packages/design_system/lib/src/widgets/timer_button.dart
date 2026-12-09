import 'dart:async';
import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:design_system/src/theme/context_ext.dart';
import 'package:design_system/src/tokens/motion.dart';
import 'package:design_system/src/tokens/radii.dart';
import 'package:design_system/src/tokens/spacing.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

/// A time found in a step, as a full-width button you can't miss: tap to
/// start, then a large live countdown, then a pulse when it is done
/// (DESIGN_SYSTEM.md §9.2, §8.2).
///
/// It fills the width its parent gives it and is at least [minHeight]
/// tall. Idle and done it is filled in `tertiary`, the loudest the accent
/// gets; running it is `tertiary-container`, so a timer waiting to start
/// stands out from one already counting. A [caption] under the main line
/// says which timer it is, such as the step and sentence it comes from.
///
/// The feature owns whether a timer is running (so running timers survive
/// step changes) and passes [startedAt]. The countdown ticks inside this
/// widget, so a ticking clock never rebuilds its parent (ENGINEERING.md §5).
/// Sound and vibration when a timer ends are the feature's job.
class const TimerButton({
  /// What the idle button says: "Start a timer for 20 minutes".
  required final String label,

  /// How long the timer runs.
  required final Duration duration,

  /// Shown once the time is up: "Time's up".
  required final String doneLabel,

  /// Called when the idle button is tapped.
  required final VoidCallback onStart,

  /// Which timer this is, under the main line in every state: "Step 2 ·
  /// Add the garlic and cook 30 seconds." Wraps to at most two lines.
  final String? caption,

  /// When the timer was started, or null while it is idle.
  final DateTime? startedAt,

  /// Called when a running or finished button is tapped, to cancel or
  /// dismiss it. Null leaves it untappable while it runs.
  final VoidCallback? onStop,
  super.key,
}) extends StatefulWidget {
  /// The least the button is tall, past the 48 dp touch target, so it is
  /// easy to see and hit with messy hands (DESIGN_SYSTEM.md §10.3).
  static const double minHeight = 64;

  @override
  State<TimerButton> createState() => _TimerButtonState();
}

class _TimerButtonState()
    extends State<TimerButton>
    with SingleTickerProviderStateMixin {
  static final _pulseCurve = SpringCurve(AppMotion.spatialFast);

  static const _iconSize = 32.0;
  static const _captionLines = 2;

  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: _pulseCurve.duration * 3,
  );
  Timer? _timer;
  Duration? _remaining;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(TimerButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.startedAt != widget.startedAt ||
        oldWidget.duration != widget.duration) {
      _sync();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulse.dispose();
    super.dispose();
  }

  /// Recomputes [_remaining] and schedules the next tick at the next whole
  /// second, so the countdown changes exactly once a second.
  void _sync() {
    _timer?.cancel();
    _timer = null;
    final startedAt = widget.startedAt;
    if (startedAt == null) {
      _remaining = null;
      _pulse.reset();
      return;
    }
    final left = startedAt.add(widget.duration).difference(clock.now());
    final wasRunning = _remaining != null && _remaining! > Duration.zero;
    _remaining = left.isNegative ? Duration.zero : left;
    if (_remaining! > Duration.zero) {
      final untilNextSecond = Duration(
        microseconds:
            _remaining!.inMicroseconds % Duration.microsecondsPerSecond,
      );
      _timer = Timer(
        untilNextSecond == Duration.zero
            ? const Duration(seconds: 1)
            : untilNextSecond,
        () => setState(_sync),
      );
    } else if (wasRunning) {
      _pulse.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.appText;
    final remaining = _remaining;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final (
      background,
      foreground,
      icon,
      title,
      titleStyle,
      onPressed,
    ) = switch (remaining) {
      null => (
        colors.tertiary,
        colors.onTertiary,
        Symbols.timer_rounded,
        widget.label,
        text.cookingTimerLabel,
        widget.onStart,
      ),
      Duration.zero => (
        colors.tertiary,
        colors.onTertiary,
        Symbols.alarm_rounded,
        widget.doneLabel,
        text.cookingTimerLabel,
        widget.onStop,
      ),
      final left => (
        colors.tertiaryContainer,
        colors.onTertiaryContainer,
        Symbols.timer_rounded,
        formatCountdown(left),
        text.cookingTimer,
        widget.onStop,
      ),
    };
    final caption = widget.caption;
    final button = FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground,
        disabledBackgroundColor: background,
        disabledForegroundColor: foreground,
        iconColor: foreground,
        disabledIconColor: foreground,
        iconSize: _iconSize,
        minimumSize: const Size.fromHeight(TimerButton.minHeight),
        // A pill on one line that stays a rounded box when the caption or
        // large text makes it taller.
        shape: const RoundedRectangleBorder(borderRadius: AppRadii.borderXl),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisSize: .min,
        children: [
          ExcludeSemantics(child: Icon(icon, fill: remaining == null ? 0 : 1)),
          const SizedBox(width: AppSpacing.space3),
          Flexible(
            child: Column(
              mainAxisSize: .min,
              children: [
                Text(
                  title,
                  style: titleStyle.copyWith(color: foreground),
                  textAlign: .center,
                ),
                if (caption != null)
                  Text(
                    caption,
                    style: context.textStyles.bodyLarge?.copyWith(
                      color: foreground,
                    ),
                    textAlign: .center,
                    maxLines: _captionLines,
                    overflow: .ellipsis,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    if (reduceMotion) return button;
    return ScaleTransition(scale: _pulse.drive(_PulseTween()), child: button);
  }
}

/// Formats a countdown, rounding up to the second: "4:05", "1:02:03".
@visibleForTesting
String formatCountdown(Duration left) {
  final total = (left.inMicroseconds / Duration.microsecondsPerSecond).ceil();
  final hours = total ~/ 3600;
  final minutes = total % 3600 ~/ 60;
  final seconds = (total % 60).toString().padLeft(2, '0');
  if (hours == 0) return '$minutes:$seconds';
  return '$hours:${minutes.toString().padLeft(2, '0')}:$seconds';
}

/// Three quick bumps in scale, back to 1 at the end. Small, since the
/// button spans the width and a big bump would reach past the page's edge.
class _PulseTween() extends Animatable<double> {
  static const _peak = 0.04;

  @override
  double transform(double t) => 1 + _peak * math.sin(3 * math.pi * t).abs();
}
