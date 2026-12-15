import 'package:collection/collection.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ingredient_parser/ingredient_parser.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sousvite/app/services/nutrition_api.dart';
import 'package:sousvite/features/editor/application/editor_draft.dart';
import 'package:sousvite/features/nutrition/nutrition.dart';

part 'editor_outline.g.dart';

// The draft's structure as id lists, so a list rebuilds only when items
// are added, removed, or moved, never while one is typed in.

/// The draft's ingredient sections, in order.
@riverpod
class EditorIngredientSectionIds() extends _$EditorIngredientSectionIds {
  @override
  List<IngredientSectionId> build(RecipeId recipeId) => [
    for (final section
        in ref
                .watch(editorDraftProvider(recipeId))
                .value
                ?.draft
                .ingredientSections ??
            const <IngredientSection>[])
      section.id,
  ];

  @override
  bool updateShouldNotify(
    List<IngredientSectionId> previous,
    List<IngredientSectionId> next,
  ) => !const ListEquality<IngredientSectionId>().equals(previous, next);
}

/// The draft's ingredient lines in [sectionId], or the loose lines when
/// it is null.
@riverpod
class EditorLineIds() extends _$EditorLineIds {
  @override
  List<IngredientLineId> build(
    RecipeId recipeId,
    IngredientSectionId? sectionId,
  ) => [
    for (final line
        in ref
                .watch(editorDraftProvider(recipeId))
                .value
                ?.draft
                .ingredientLines ??
            const <IngredientLine>[])
      if (line.sectionId == sectionId) line.id,
  ];

  @override
  bool updateShouldNotify(
    List<IngredientLineId> previous,
    List<IngredientLineId> next,
  ) => !const ListEquality<IngredientLineId>().equals(previous, next);
}

/// The draft's step sections, in order.
@riverpod
class EditorStepSectionIds() extends _$EditorStepSectionIds {
  @override
  List<StepSectionId> build(RecipeId recipeId) => [
    for (final section
        in ref.watch(editorDraftProvider(recipeId)).value?.draft.stepSections ??
            const <StepSection>[])
      section.id,
  ];

  @override
  bool updateShouldNotify(
    List<StepSectionId> previous,
    List<StepSectionId> next,
  ) => !const ListEquality<StepSectionId>().equals(previous, next);
}

/// The draft's steps in [sectionId], or the loose steps when it is null.
@riverpod
class EditorStepIds() extends _$EditorStepIds {
  @override
  List<RecipeStepId> build(RecipeId recipeId, StepSectionId? sectionId) => [
    for (final step
        in ref.watch(editorDraftProvider(recipeId)).value?.draft.steps ??
            const <RecipeStep>[])
      if (step.sectionId == sectionId) step.id,
  ];

  @override
  bool updateShouldNotify(
    List<RecipeStepId> previous,
    List<RecipeStepId> next,
  ) => !const ListEquality<RecipeStepId>().equals(previous, next);
}

/// The product a draft line was scanned from in this edit, or null.
@riverpod
ScannedProduct? editorScannedProduct(
  Ref ref,
  RecipeId recipeId,
  IngredientLineId lineId,
) => ref.watch(
  editorDraftProvider(recipeId)
      .select((draft) => draft.value?.scannedProducts[lineId]),
);

/// What the user said a scanned line uses, in grams, or null to weigh the
/// line's own amount.
@riverpod
double? editorScannedGrams(
  Ref ref,
  RecipeId recipeId,
  IngredientLineId lineId,
) => ref.watch(
  editorDraftProvider(recipeId)
      .select((draft) => draft.value?.scannedGrams[lineId]),
);

/// One draft line, or null once it is removed.
@riverpod
IngredientLine? editorLine(
  Ref ref,
  RecipeId recipeId,
  IngredientLineId lineId,
) => ref.watch(
  editorDraftProvider(recipeId).select(
    (draft) => draft.value?.draft.ingredientLines.firstWhereOrNull(
      (l) => l.id == lineId,
    ),
  ),
);

/// Whether [lineId] can have its package's barcode scanned for its
/// nutrition: it names an ingredient, and no product was scanned for it in
/// this edit. A matched line can be scanned too, to replace its food with
/// the product used.
@riverpod
bool editorLineCanScan(Ref ref, RecipeId recipeId, IngredientLineId lineId) =>
    ref.watch(
      editorLineProvider(recipeId, lineId).select((line) => line?.name != null),
    ) &&
    ref.watch(editorScannedProductProvider(recipeId, lineId)) == null;

/// What the whole recipe uses of a draft line written per serving, "4
/// slices bread per serving", and the servings it is for. Null for any
/// other line.
typedef PerServingTotal = ({
  Quantity quantity,
  Quantity? quantityMax,
  Unit? unit,
  String? countWord,
  Quantity servings,
});

/// The [PerServingTotal] of [lineId], or null when it isn't written per
/// serving or has no amount.
@riverpod
PerServingTotal? editorPerServingTotal(
  Ref ref,
  RecipeId recipeId,
  IngredientLineId lineId,
) => ref.watch(
  editorDraftProvider(recipeId).select((state) {
    final draft = state.value?.draft;
    final line = draft?.ingredientLines.firstWhereOrNull((l) => l.id == lineId);
    final quantity = line?.quantity;
    if (draft == null ||
        line == null ||
        quantity == null ||
        !isPerServing(line.rawText)) {
      return null;
    }
    return (
      quantity: quantity,
      quantityMax: line.quantityMax,
      unit: line.unit,
      countWord: line.countWord,
      servings: draft.recipe.servings,
    );
  }),
);

/// Whether a draft line can be switched to per serving, which needs a
/// name, and whether it is.
@riverpod
({bool canToggle, bool perServing}) editorLinePerServing(
  Ref ref,
  RecipeId recipeId,
  IngredientLineId lineId,
) => ref.watch(
  editorLineProvider(recipeId, lineId).select(
    (line) => (
      canToggle: line?.name != null,
      perServing: line != null && isPerServing(line.rawText),
    ),
  ),
);

/// Whether a saved line has no nutrition and nothing scanned for it in
/// this edit, so the editor offers to scan its package.
@riverpod
bool editorLineMissingNutrition(
  Ref ref,
  RecipeId recipeId,
  IngredientLineId lineId,
) =>
    ref.watch(editorLineCanScanProvider(recipeId, lineId)) &&
    ref.watch(isLineUnmatchedProvider(recipeId, lineId));
