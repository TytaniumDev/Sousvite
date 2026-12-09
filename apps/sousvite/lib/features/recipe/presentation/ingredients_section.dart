import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/recipe/application/ingredient_plan.dart';
import 'package:sousvite/features/recipe/application/recipe_data.dart';
import 'package:sousvite/features/recipe/application/recipe_outline.dart';
import 'package:sousvite/features/recipe/presentation/recipe_ingredient_row.dart';
import 'package:sousvite/features/recipe/presentation/recipe_servings.dart';
import 'package:sousvite/features/recipe/presentation/recipe_unit_picker.dart';
import 'package:sousvite/features/recipe/presentation/section_title.dart';
import 'package:sousvite/l10n/l10n.dart';
import 'package:sousvite/shared/widgets/async_value_view.dart';

/// Ingredients with the servings stepper and unit choice, grouped by the
/// step that uses them, with the ones that need prep first
/// (DESIGN_SYSTEM.md §10.1). A recipe whose steps mention no ingredient
/// lists them by section instead.
class const IngredientsSection({
  /// The recipe whose ingredients this shows.
  required final RecipeId recipeId,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .start,
    children: [
      SectionTitle(context.l10n.recipe_ingredients),
      const SizedBox(height: AppSpacing.space3),
      Wrap(
        spacing: AppSpacing.space2,
        runSpacing: AppSpacing.space2,
        crossAxisAlignment: .center,
        children: [
          RecipeServings(recipeId: recipeId),
          RecipeUnitPicker(recipeId: recipeId),
        ],
      ),
      const SizedBox(height: AppSpacing.space1),
      CompactDensity(child: _IngredientList(recipeId: recipeId)),
    ],
  );
}

/// Rebuilds only when lines are added, removed, moved, or regrouped.
class const _IngredientList({required final RecipeId recipeId})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncValueView(
    value: ref.watch(ingredientPlanProvider(recipeId)),
    data: (plan) => switch (plan) {
      final plan? => _PlannedList(recipeId: recipeId, plan: plan),
      null => _SectionList(recipeId: recipeId),
    },
  );
}

/// Prep first, then each step's ingredients, then the rest.
class const _PlannedList({
  required final RecipeId recipeId,
  required final IngredientPlan plan,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        if (plan.prep.isNotEmpty || plan.spiceBowls.isNotEmpty) ...[
          _GroupHeader(
            label: l10n.recipe_prepGroup,
            detail: l10n.recipe_prepCount(
              plan.prep.length + plan.spiceBowls.length,
            ),
            accent: context.colors.tertiary,
          ),
          for (final prep in plan.prep)
            RecipeIngredientRow(
              // A prep line is listed again under its step, so its key
              // says which group it is in.
              key: ValueKey((#prep, prep.lineId)),
              recipeId: recipeId,
              lineId: prep.lineId,
              showPreparation: false,
              opensSheet: true,
              note: [
                for (final action in prep.actions)
                  l10n.recipe_prepAction(action.name),
              ].join(', '),
            ),
          for (final step in plan.spiceBowls)
            _SpiceBowl(
              // The bowl is listed again under its step.
              key: ValueKey((#prep, step.stepId)),
              recipeId: recipeId,
              label: l10n.recipe_spiceBowlFor(step.number),
              lineIds: step.spiceBowl,
              inPrep: true,
            ),
        ],
        for (final step in plan.steps) ...[
          _StepHeader(
            key: ValueKey(step.stepId),
            recipeId: recipeId,
            stepId: step.stepId,
            number: step.number,
          ),
          for (final lineId in step.lineIds)
            if (step.spiceBowl.isNotEmpty && lineId == step.spiceBowl.first)
              _SpiceBowl(
                key: ValueKey((#bowl, step.stepId)),
                recipeId: recipeId,
                label: l10n.recipe_spiceBowl,
                lineIds: step.spiceBowl,
              )
            else if (!step.spiceBowl.contains(lineId))
              RecipeIngredientRow(
                key: ValueKey(lineId),
                recipeId: recipeId,
                lineId: lineId,
                showMissingNutrition: true,
                opensSheet: true,
              ),
        ],
        if (plan.otherLineIds.isNotEmpty) ...[
          _GroupHeader(
            label: l10n.recipe_otherIngredients,
            accent: context.colors.primary,
          ),
          for (final lineId in plan.otherLineIds)
            RecipeIngredientRow(
              key: ValueKey(lineId),
              recipeId: recipeId,
              lineId: lineId,
              showMissingNutrition: true,
              opensSheet: true,
            ),
        ],
      ],
    );
  }
}

/// Spices to measure into one bowl ahead, so a step adds them at once:
/// under a bowl label, on a tinted panel that sets them apart from the
/// lines around them. In Prep it says which step the bowl is for.
class const _SpiceBowl({
  required final RecipeId recipeId,
  required final String label,
  required final List<IngredientLineId> lineIds,
  final bool inPrep = false,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.space1),
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLow,
        borderRadius: AppRadii.borderMd,
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.space2,
          bottom: AppSpacing.space1,
        ),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            _SpiceBowlLabel(label),
            for (final lineId in lineIds)
              RecipeIngredientRow(
                key: ValueKey(lineId),
                recipeId: recipeId,
                lineId: lineId,
                showMissingNutrition: !inPrep,
                showPreparation: !inPrep,
                opensSheet: true,
              ),
          ],
        ),
      ),
    ),
  );
}

/// A bowl icon and "Spice bowl", in the Prep accent.
/// The icon lines up with the amounts under it.
class const _SpiceBowlLabel(final String label) extends StatelessWidget {
  static const double _iconSize = 16;

  @override
  Widget build(BuildContext context) {
    final accent = context.colors.tertiary;
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: AppSpacing.space4 + IngredientRow.amountPadding,
        end: AppSpacing.space4,
      ),
      child: Row(
        spacing: AppSpacing.space2,
        children: [
          ExcludeSemantics(
            child: Icon(
              Symbols.rice_bowl_rounded,
              size: _iconSize,
              color: accent,
            ),
          ),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                label,
                style: context.textStyles.labelMedium?.copyWith(color: accent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The ingredients by section, as written, for a recipe whose steps
/// mention none of them.
class const _SectionList({required final RecipeId recipeId})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncValueView(
    value: ref.watch(ingredientOutlineProvider(recipeId)),
    data: (outline) => Column(
      crossAxisAlignment: .stretch,
      children: [
        for (final group in outline.groups) ...[
          if (group.sectionId case final sectionId?)
            _IngredientSectionName(
              key: ValueKey(sectionId),
              recipeId: recipeId,
              sectionId: sectionId,
            ),
          for (final lineId in group.lineIds)
            RecipeIngredientRow(
              key: ValueKey(lineId),
              recipeId: recipeId,
              lineId: lineId,
              showMissingNutrition: true,
              opensSheet: true,
            ),
        ],
      ],
    ),
  );
}

/// "Step 2" and the start of the step's words, over the ingredients it
/// uses. Rebuilds only when those words change.
class const _StepHeader({
  required final RecipeId recipeId,
  required final RecipeStepId stepId,
  required final int number,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => _GroupHeader(
    label: context.l10n.recipe_stepLabel(number),
    detail: ref.watch(
      recipeStepProvider(
        recipeId,
        stepId,
      ).select((step) => step == null ? null : firstSentence(step.text)),
    ),
    accent: context.colors.primary,
  );
}

/// The first sentence of [text], for a step's header: "Heat the oil in a
/// large skillet" from "Heat the oil in a large skillet. Add the onion…".
@visibleForTesting
String firstSentence(String text) =>
    text.trim().split(RegExp(r'(?<=[.!?])\s|\n')).first.trim();

/// A group's label, such as "Prep" or "Step 2", with a short [detail] after
/// it on one line, over a thin rule.
class const _GroupHeader({
  required final String label,
  required final Color accent,
  final String? detail,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final detail = this.detail;
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.space4,
        bottom: AppSpacing.space1,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: colors.outlineVariant)),
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.space1),
          child: Semantics(
            header: true,
            child: Row(
              crossAxisAlignment: .baseline,
              textBaseline: .alphabetic,
              spacing: AppSpacing.space2,
              children: [
                Text(
                  label,
                  style: context.textStyles.labelLarge?.copyWith(color: accent),
                ),
                if (detail != null && detail.isNotEmpty)
                  Expanded(
                    child: Text(
                      detail,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: context.textStyles.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class const _IngredientSectionName({
  required final RecipeId recipeId,
  required final IngredientSectionId sectionId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => Padding(
    padding: const EdgeInsets.only(
      top: AppSpacing.space4,
      bottom: AppSpacing.space1,
    ),
    child: Semantics(
      header: true,
      child: Text(
        ref.watch(ingredientSectionNameProvider(recipeId, sectionId)) ?? '',
        style: context.textStyles.titleSmall,
      ),
    ),
  );
}
