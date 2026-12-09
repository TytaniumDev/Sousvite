import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/cooking/application/cooking_steps.dart';
import 'package:sousvite/features/cooking/application/cooking_timers.dart';
import 'package:sousvite/l10n/l10n.dart';

/// Running timers, pinned above Back and Next so they stay visible on
/// every step (DESIGN_SYSTEM.md §10.3), one full-width button each, saying
/// which step and sentence set it. Hidden when none are running.
class const TimerTray({
  /// The recipe being cooked.
  required final RecipeId recipeId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Changes only when a timer starts or stops; each button ticks itself.
    final keys = ref.watch(cookingTimersProvider(recipeId)).keys.toList();
    if (keys.isEmpty) return const SizedBox.shrink();
    return ReadingColumn(
      builder: (context, insets) => Padding(
        padding:
            insets +
            const EdgeInsets.only(
              left: AppSpacing.space4,
              right: AppSpacing.space4,
              top: AppSpacing.space4,
            ),
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: AppSpacing.space2,
          children: [
            for (final key in keys)
              _TrayTimer(key: ValueKey(key), recipeId: recipeId, timerKey: key),
          ],
        ),
      ),
    );
  }
}

/// One running timer, captioned "Step 2 · Add the garlic and cook 30
/// seconds."
class const _TrayTimer({
  required final RecipeId recipeId,
  required final String timerKey,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timer = ref.watch(
      cookingTimersProvider(recipeId).select((timers) => timers[timerKey]),
    );
    if (timer == null) return const SizedBox.shrink();
    final number = ref.watch(cookingStepNumberProvider(recipeId, timer.stepId));
    final l10n = context.l10n;
    final sentence = timer.sentence;
    return TimerButton(
      // Never shown: a tray timer is always running or done.
      label: l10n.cooking_timerDone,
      caption: switch ((number, sentence)) {
        (null, _) => sentence,
        (final number?, null) => l10n.cooking_timerStep(number),
        (final number?, final sentence?) => l10n.cooking_timerCaption(
          number,
          sentence,
        ),
      },
      duration: timer.duration,
      startedAt: timer.startedAt,
      doneLabel: l10n.cooking_timerDone,
      onStart: () {},
      onStop: () =>
          ref.read(cookingTimersProvider(recipeId).notifier).stop(timerKey),
    );
  }
}
