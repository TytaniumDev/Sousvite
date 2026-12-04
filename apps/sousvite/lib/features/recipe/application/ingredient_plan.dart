import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ingredient_parser/ingredient_parser.dart';
import 'package:measuring/measuring.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sousvite/features/recipe/application/recipe_data.dart';
import 'package:sousvite/features/recipe/application/recipe_outline.dart';
import 'package:sousvite/features/recipe/application/step_parts.dart';
import 'package:sousvite/shared/async/combine_async.dart';

part 'ingredient_plan.freezed.dart';
part 'ingredient_plan.g.dart';

/// The recipe page's ingredients in the order they are used: what to prep
/// before starting, then each step's ingredients, then the rest. Only ids,
/// like the outlines, so the list rebuilds only when its shape changes.
@freezed
abstract class IngredientPlan with _$IngredientPlan {
  const factory({
    /// The lines that need work before cooking starts, in list order.
    required List<PrepIngredient> prep,

    /// The steps that use ingredients, in cooking order.
    required List<StepIngredients> steps,

    /// The lines no step uses, such as "salt to taste", in list order.
    required List<IngredientLineId> otherLineIds,
  }) = _IngredientPlan;
}

/// A line that needs prep, and the prep it needs, in order.
@freezed
abstract class PrepIngredient with _$PrepIngredient {
  const factory({
    required IngredientLineId lineId,
    required List<PrepAction> actions,
  }) = _PrepIngredient;
}

/// The lines one step uses, in the order the step mentions them.
@freezed
abstract class StepIngredients with _$StepIngredients {
  const factory({
    required RecipeStepId stepId,

    /// The step's number in the whole recipe, from 1.
    required int number,
    required List<IngredientLineId> lineIds,
  }) = _StepIngredients;
}

/// The recipe's ingredients grouped by the step that uses them, with the
/// prep they need first (PRD 7.2).
///
/// A line belongs to the step where smart step text places its amount,
/// as in cooking mode, so a line used in two steps is listed under the
/// first. Null when no step mentions any line, as in a recipe without
/// steps; the page then lists the ingredients by section.
@riverpod
AsyncValue<IngredientPlan?> ingredientPlan(Ref ref, RecipeId recipeId) =>
    combineAsync2(
      combineAsync2(
        ref.watch(ingredientOutlineProvider(recipeId)),
        ref.watch(stepOutlineProvider(recipeId)),
        (ingredients, steps) => (ingredients: ingredients, steps: steps),
      ),
      combineAsync2(
        ref.watch(ingredientLinesProvider(recipeId)),
        ref.watch(smartStepPartsProvider(recipeId)),
        (lines, parts) => (lines: lines, parts: parts),
      ),
      (outlines, data) => planIngredients(
        lineIds: [
          for (final group in outlines.ingredients.groups) ...group.lineIds,
        ],
        stepIds: [for (final step in outlines.steps.steps) step.stepId],
        lines: data.lines,
        parts: data.parts,
      ),
    );

/// Plans [lineIds] (in list order) across [stepIds] (in cooking order).
@visibleForTesting
IngredientPlan? planIngredients({
  required List<IngredientLineId> lineIds,
  required List<RecipeStepId> stepIds,
  required List<IngredientLine> lines,
  required Map<RecipeStepId, List<StepPart>> parts,
}) {
  final used = <IngredientLineId>{};
  final stepPrep = <IngredientLineId, List<PrepAction>>{};
  final steps = <StepIngredients>[];
  for (final (index, stepId) in stepIds.indexed) {
    final stepParts = parts[stepId] ?? const <StepPart>[];
    final mentioned = [
      for (final mention in stepParts.mentions)
        if (used.add(mention.lineId)) mention.lineId,
    ];
    if (mentioned.isEmpty) continue;
    steps.add(
      StepIngredients(stepId: stepId, number: index + 1, lineIds: mentioned),
    );
    for (final MapEntry(:key, :value) in stepPrepActions(stepParts).entries) {
      stepPrep.putIfAbsent(key, () => value);
    }
  }
  if (steps.isEmpty) return null;

  final byId = {for (final line in lines) line.id: line};
  return IngredientPlan(
    prep: [
      for (final lineId in lineIds)
        if (_prepOf(byId[lineId], stepPrep[lineId]) case final actions
            when actions.isNotEmpty)
          PrepIngredient(lineId: lineId, actions: actions),
    ],
    steps: steps,
    otherLineIds: [
      for (final lineId in lineIds)
        if (!used.contains(lineId)) lineId,
    ],
  );
}

/// The prep [line] names, then any more its step names.
List<PrepAction> _prepOf(IngredientLine? line, List<PrepAction>? fromStep) => [
  ...{...prepActions(line?.rawText ?? ''), ...?fromStep},
];
