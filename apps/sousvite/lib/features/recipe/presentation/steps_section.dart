import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/recipe/application/ingredient_plan.dart';
import 'package:sousvite/features/recipe/application/recipe_data.dart';
import 'package:sousvite/features/recipe/application/recipe_outline.dart';
import 'package:sousvite/features/recipe/presentation/section_title.dart';
import 'package:sousvite/features/recipe/presentation/smart_step_text.dart';
import 'package:sousvite/l10n/l10n.dart';
import 'package:sousvite/shared/widgets/async_value_view.dart';

/// The steps, grouped by section and numbered through the whole recipe,
/// after a prep step for each spice bowl.
class const StepsSection({
  /// The recipe whose steps this shows.
  required final RecipeId recipeId,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .stretch,
    children: [
      SectionTitle(context.l10n.recipe_steps),
      _SpiceBowlSteps(recipeId: recipeId),
      _StepList(recipeId: recipeId),
    ],
  );
}

/// Rebuilds only when steps are added, removed, moved, or regrouped.
class const _StepList({required final RecipeId recipeId})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncValueView(
    value: ref.watch(stepOutlineProvider(recipeId)),
    data: (outline) {
      var number = 0;
      return Column(
        crossAxisAlignment: .stretch,
        children: [
          for (final group in outline.groups) ...[
            if (group.sectionId case final sectionId?)
              _StepSectionHeader(
                key: ValueKey(sectionId),
                recipeId: recipeId,
                sectionId: sectionId,
                stepCount: group.stepIds.length,
              ),
            for (final stepId in group.stepIds)
              RecipeStepTile(
                key: ValueKey(stepId),
                recipeId: recipeId,
                stepId: stepId,
                number: ++number,
              ),
          ],
        ],
      );
    },
  );
}

/// A prep step for each step's spice bowl, before the numbered steps.
/// Rebuilds only when the recipe's plan changes.
class const _SpiceBowlSteps({required final RecipeId recipeId})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bowls = ref.watch(ingredientPlanProvider(recipeId)).value?.spiceBowls;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        for (final step in bowls ?? const <StepIngredients>[])
          _SpiceBowlStep(
            key: ValueKey(step.stepId),
            recipeId: recipeId,
            number: step.number,
            lineIds: step.spiceBowl,
          ),
      ],
    );
  }
}

/// "Mix the garam masala, ground cumin and ground turmeric in a small bowl
/// for step 2.", beside a bowl where steps have their number. Rebuilds
/// only when the spices' names change.
class const _SpiceBowlStep({
  required final RecipeId recipeId,
  required final int number,
  required final List<IngredientLineId> lineIds,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final names = [
      for (final lineId in lineIds)
        ?ref.watch(
          ingredientLineProvider(
            recipeId,
            lineId,
          ).select((line) => line == null ? null : line.name ?? line.rawText),
        ),
    ];
    final spices = names.length < 2
        ? names.join()
        : l10n.recipe_listAnd(
            names.take(names.length - 1).join(', '),
            names.last,
          );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.space3),
      child: MergeSemantics(
        child: Row(
          crossAxisAlignment: .start,
          children: [
            SizedBox(
              width: AppSpacing.space8,
              child: Semantics(
                label: l10n.recipe_prepGroup,
                child: ExcludeSemantics(
                  child: Icon(
                    Symbols.rice_bowl_rounded,
                    color: context.colors.tertiary,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Text(
                l10n.recipe_spiceBowlStep(spices, number),
                style: context.textStyles.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class const _StepSectionHeader({
  required final RecipeId recipeId,
  required final StepSectionId sectionId,
  required final int stepCount,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => SectionHeader(
    title: ref.watch(stepSectionNameProvider(recipeId, sectionId)) ?? '',
    countLabel: context.l10n.recipe_stepCount(stepCount),
  );
}

/// One numbered step, with amounts placed inline. Rebuilds only when its
/// number changes; [SmartStepText] rebuilds for its words and amounts.
class const RecipeStepTile({
  /// The recipe the step belongs to.
  required final RecipeId recipeId,

  /// The step to show.
  required final RecipeStepId stepId,

  /// Its number in the whole recipe, from 1.
  required final int number,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.space3),
    child: MergeSemantics(
      child: Row(
        crossAxisAlignment: .start,
        children: [
          SizedBox(
            width: AppSpacing.space8,
            child: Semantics(
              label: context.l10n.recipe_stepLabel(number),
              child: ExcludeSemantics(
                child: Text(
                  '$number',
                  style: context.textStyles.titleMedium?.copyWith(
                    color: context.colors.primary,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: SmartStepText(recipeId: recipeId, stepId: stepId),
          ),
        ],
      ),
    ),
  );
}
