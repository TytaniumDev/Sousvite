import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:measuring/measuring.dart';
import 'package:sousvite/features/cooking/application/checked_ingredients.dart';
import 'package:sousvite/features/cooking/application/cooking_timers.dart';
import 'package:sousvite/features/cooking/application/measuring_plan.dart';
import 'package:sousvite/features/cooking/application/step_ingredients.dart';
import 'package:sousvite/features/recipe/recipe.dart';
import 'package:sousvite/l10n/l10n.dart';
import 'package:sousvite/shared/units/unit_words.dart';

/// One step: the ingredients it uses, its text, and its timers. The
/// ingredients come first so you can get them ready. With room for two
/// panes they sit in a side pane after the step instead (DESIGN_SYSTEM.md
/// §10.3).
class const CookingStepPage({
  /// The recipe being cooked.
  required final RecipeId recipeId,

  /// The step this page shows.
  required final RecipeStepId stepId,
  super.key,
}) extends StatelessWidget {
  static const _padding = EdgeInsets.all(AppSpacing.space6);

  @override
  Widget build(BuildContext context) {
    final step = [
      CookingStepText(recipeId: recipeId, stepId: stepId),
      const SizedBox(height: AppSpacing.space4),
      StepTimers(recipeId: recipeId, stepId: stepId),
    ];
    final ingredients = StepIngredients(recipeId: recipeId, stepId: stepId);
    return PaneLayout(
      main: (context, insets) => FadingEdges(
        child: ListView(padding: insets + _padding, children: step),
      ),
      side: (context, insets) => FadingEdges(
        child: ListView(padding: insets + _padding, children: [ingredients]),
      ),
      onePane: (context, insets) => FadingEdges(
        child: ListView(
          padding: insets + _padding,
          children: [ingredients, ...step],
        ),
      ),
    );
  }
}

/// The step's words in the large cooking style, with each ingredient's
/// amount placed inline, scaled and converted like the ingredient list.
/// Read out when the step changes.
class const CookingStepText({
  /// The recipe being cooked.
  required final RecipeId recipeId,

  /// The step to show.
  required final RecipeStepId stepId,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final large = WindowSizeClass.of(context) != .compact;
    final styles = context.appText;
    return Semantics(
      liveRegion: true,
      child: SmartStepText(
        recipeId: recipeId,
        stepId: stepId,
        style: large ? styles.cookingStepLarge : styles.cookingStep,
        amountStyle: large ? styles.cookingAmountLarge : styles.cookingAmount,
      ),
    );
  }
}

/// A full-width timer button for each time the step mentions ("bake 20
/// minutes"). When there are two or more, each shows the sentence it
/// comes from, so they can be told apart.
class const StepTimers({
  /// The recipe being cooked.
  required final RecipeId recipeId,

  /// The step whose times these are.
  required final RecipeStepId stepId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = ref.watch(
      recipeStepProvider(recipeId, stepId).select((step) => step?.text ?? ''),
    );
    final timers = findTimers(text);
    if (timers.isEmpty) return const SizedBox.shrink();
    final captioned = timers.length > 1;
    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.space2,
      children: [
        for (final (index, timer) in timers.indexed)
          _StepTimerButton(
            key: ValueKey(timerKey(stepId, index)),
            recipeId: recipeId,
            stepId: stepId,
            timerKey: timerKey(stepId, index),
            timer: timer,
            sentence: timerSentence(text, timer),
            captioned: captioned,
          ),
      ],
    );
  }
}

/// One timer. A range counts down its shorter end, so you check early.
class const _StepTimerButton({
  required final RecipeId recipeId,
  required final RecipeStepId stepId,
  required final String timerKey,
  required final StepTimer timer,
  required final String? sentence,
  required final bool captioned,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timers = ref.read(cookingTimersProvider(recipeId).notifier);
    final l10n = context.l10n;
    return TimerButton(
      label: l10n.cooking_startTimer(timer.text),
      caption: captioned ? sentence : null,
      duration: timer.minimum,
      doneLabel: l10n.cooking_timerDone,
      startedAt: ref.watch(timerStartedAtProvider(recipeId, timerKey)),
      onStart: () => timers.start(
        timerKey,
        stepId: stepId,
        sentence: sentence,
        duration: timer.minimum,
      ),
      onStop: () => timers.stop(timerKey),
    );
  }
}

/// A compact checklist of just this step's ingredients, each with the
/// measuring tools for its amount, in small type. It starts collapsed to
/// its heading and count, so the step gets the screen; tap to open it.
/// Hidden when the step uses none. Leaves space under itself for the step
/// text when it shows.
class const StepIngredients({
  /// The recipe being cooked.
  required final RecipeId recipeId,

  /// The step whose ingredients these are.
  required final RecipeStepId stepId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lineIds = ref.watch(stepIngredientIdsProvider(recipeId, stepId));
    if (lineIds.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.space6),
      child: CompactDensity(
        child: _CollapsedIngredients(
          count: lineIds.length,
          children: [
            for (final lineId in lineIds)
              _CheckableIngredient(
                key: ValueKey(lineId),
                recipeId: recipeId,
                lineId: lineId,
              ),
          ],
        ),
      ),
    );
  }
}

/// The heading and count, which opens to show [children]. Starts closed.
class const _CollapsedIngredients({
  required final int count,
  required final List<Widget> children,
}) extends StatefulWidget {
  @override
  State<_CollapsedIngredients> createState() => _CollapsedIngredientsState();
}

class _CollapsedIngredientsState() extends State<_CollapsedIngredients> {
  static final _turn = SpringCurve(AppMotion.spatialFast);

  var _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return ExpansionTile(
      title: Text(
        l10n.cooking_stepIngredients,
        style: context.appText.cookingSection,
      ),
      subtitle: Text(l10n.cooking_stepIngredientCount(widget.count)),
      trailing: AnimatedRotation(
        turns: _open ? 0.5 : 0,
        duration: reduceMotion ? Duration.zero : _turn.duration,
        curve: _turn,
        child: const Icon(Symbols.expand_more_rounded),
      ),
      onExpansionChanged: (open) => setState(() => _open = open),
      // The step page already pads the content.
      tilePadding: .zero,
      childrenPadding: .zero,
      shape: const Border(),
      collapsedShape: const Border(),
      children: widget.children,
    );
  }
}

class const _CheckableIngredient({
  required final RecipeId recipeId,
  required final IngredientLineId lineId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(lineMeasuringPlanProvider(recipeId, lineId));
    final text = context.appText;
    return RecipeIngredientRow(
      recipeId: recipeId,
      lineId: lineId,
      style: text.cookingIngredient,
      amountStyle: text.cookingIngredientAmount,
      checked: ref.watch(isIngredientCheckedProvider(recipeId, lineId)),
      onChanged: (checked) => ref
          .read(checkedIngredientsProvider(recipeId).notifier)
          .setChecked(lineId, checked: checked),
      guide: plan == null ? null : _MeasuringGuide(plan: plan),
    );
  }
}

/// "Use ½ Tbsp": the cups and spoons to fill, each as many times as it
/// takes.
class const _MeasuringGuide({required final List<ToolUse> plan})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MeasuringGuide(
      label: l10n.cooking_measureWith,
      tools: [
        for (final use in plan)
          for (var i = 0; i < use.count; i++)
            (
              quantity: use.tool.quantity,
              unit: l10n.unitWord(use.tool.unit, use.tool.quantity) ?? '',
            ),
      ],
    );
  }
}
