import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/cooking/application/cooking_steps.dart';
import 'package:sousvite/features/cooking/application/cooking_timers.dart';
import 'package:sousvite/features/cooking/presentation/timer_caption.dart';
import 'package:sousvite/l10n/l10n.dart';

/// When a timer's time is up, covers cooking mode in soft terracotta with
/// "Time's up", which timer it was, and one big Stop button, while the
/// alarm rings (DESIGN_SYSTEM.md §10.3). Hard to miss on a phone that is
/// on silent across the kitchen (Tyler, 2026-12-09). Shows nothing while
/// no timer is done.
class const TimerAlert({
  /// The recipe being cooked.
  required final RecipeId recipeId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final key = ref.watch(doneTimerKeyProvider(recipeId));
    if (key == null) return const SizedBox.shrink();
    return _Alert(key: ValueKey(key), recipeId: recipeId, timerKey: key);
  }
}

class const _Alert({
  required final RecipeId recipeId,
  required final String timerKey,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timer = ref.watch(
      cookingTimersProvider(recipeId).select((timers) => timers[timerKey]),
    );
    final number = timer == null
        ? null
        : ref.watch(cookingStepNumberProvider(recipeId, timer.stepId));
    final colors = context.colors;
    final l10n = context.l10n;
    final caption = timerCaption(
      l10n,
      stepNumber: number,
      sentence: timer?.sentence,
    );
    return Material(
      color: colors.tertiaryContainer,
      child: SafeArea(
        child: ReadingColumn(
          builder: (context, insets) => Padding(
            padding: insets + const EdgeInsets.all(AppSpacing.space6),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                const Spacer(),
                const _RingingIcon(),
                const SizedBox(height: AppSpacing.space6),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    l10n.cooking_timerDone,
                    textAlign: .center,
                    style: context.appText.cookingTimer.copyWith(
                      color: colors.onTertiaryContainer,
                    ),
                  ),
                ),
                if (caption != null) ...[
                  const SizedBox(height: AppSpacing.space4),
                  Text(
                    caption,
                    textAlign: .center,
                    style: context.appText.cookingSection.copyWith(
                      color: colors.onTertiaryContainer,
                    ),
                  ),
                ],
                const Spacer(),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.onTertiaryContainer,
                    foregroundColor: colors.tertiaryContainer,
                    minimumSize: const Size.fromHeight(TimerButton.minHeight),
                    textStyle: context.appText.cookingTimerLabel,
                  ),
                  onPressed: () => ref
                      .read(cookingTimersProvider(recipeId).notifier)
                      .stop(timerKey),
                  child: Text(l10n.cooking_stopAlarm),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A big alarm clock that rocks, like a ringing bell. Still when motion
/// is reduced.
class const _RingingIcon() extends StatefulWidget {
  @override
  State<_RingingIcon> createState() => _RingingIconState();
}

class _RingingIconState()
    extends State<_RingingIcon>
    with SingleTickerProviderStateMixin {
  static const _size = 96.0;
  static const _swing = 0.03;

  late final AnimationController _rock = AnimationController(
    vsync: this,
    duration: SpringCurve(AppMotion.spatialFast).duration,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _rock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      Symbols.alarm_rounded,
      size: _size,
      fill: 1,
      color: context.colors.onTertiaryContainer,
    );
    if (MediaQuery.disableAnimationsOf(context)) return icon;
    return RotationTransition(
      turns: Tween(begin: -_swing, end: _swing).animate(_rock),
      child: icon,
    );
  }
}
