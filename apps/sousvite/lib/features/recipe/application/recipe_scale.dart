import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ingredient_parser/ingredient_parser.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sousvite/features/recipe/application/jarred_garlic.dart';
import 'package:sousvite/features/recipe/application/minced_ginger.dart';
import 'package:sousvite/features/recipe/application/recipe_data.dart';
import 'package:sousvite/features/recipe/application/recipe_units.dart';
import 'package:sousvite/features/settings/settings.dart';

part 'recipe_scale.g.dart';

/// How much this recipe is scaled for cooking: 2 is a double batch
/// (PRD 7.6). Shared by the recipe page and cooking mode, so amounts in the
/// steps follow the scaling chosen on the page.
///
/// This is not the serving size that per-serving nutrition divides by;
/// that is remembered in `UserRecipePrefs` (PRD 7.4). The scale lasts while
/// the app runs.
@Riverpod(keepAlive: true)
class RecipeScale() extends _$RecipeScale {
  @override
  Quantity build(RecipeId recipeId) => Quantity.one;

  /// Scales by a multiplier, such as 2 for a double batch. Ignores zero
  /// and negative values.
  void scaleBy(Quantity factor) {
    if (factor > Quantity.zero) state = factor;
  }

  /// Scales a recipe written for [from] servings so the batch makes
  /// [servings]. Does nothing when [from] is not positive.
  ///
  /// The caller passes the recipe's servings, which it already shows,
  /// because a keep-alive provider can't watch the recipe.
  void scaleToServings(Quantity servings, {required Quantity from}) {
    if (from <= Quantity.zero) return;
    scaleBy(servingsMultiplier(from: from, to: servings));
  }

  /// Back to the recipe as written.
  void reset() => state = Quantity.one;
}

/// How many servings the batch makes at the current scale. Null until the
/// recipe loads.
@riverpod
Quantity? scaledServings(Ref ref, RecipeId recipeId) {
  final base = ref.watch(
    recipeProvider(recipeId).select((recipe) => recipe.value?.servings),
  );
  if (base == null) return null;
  return base * ref.watch(recipeScaleProvider(recipeId));
}

/// One ingredient line's amount as shown: `amount`, and for a range such
/// as "2–3 cups" the top of the range, `upTo`.
typedef LineAmount = ({Amount amount, Amount? upTo});

/// One line's amount at the current scale, in this recipe's unit system
/// (PRD 7.6). Null while loading, once the line is gone, or when the line
/// has no amount ("salt to taste").
///
/// As written, amounts are shown exactly as the recipe has them. Once
/// scaled or converted, they are rounded to something people can measure.
/// Garlic cloves are shown as jarred garlic while that is on; only those
/// lines watch the setting.
@riverpod
LineAmount? lineAmount(Ref ref, RecipeId recipeId, IngredientLineId lineId) {
  final written = ref.watch(
    ingredientLineProvider(recipeId, lineId).select(
      (line) => line?.quantity == null
          ? null
          : (
              amount: Amount(line!.quantity!, line.unit),
              upTo: line.quantityMax == null
                  ? null
                  : Amount(line.quantityMax!, line.unit),
              garlic: isGarlicCloves(
                name: line.name ?? line.rawText,
                unit: line.unit,
                countWord: line.countWord,
              ),
            ),
    ),
  );
  if (written == null) return null;
  final factor = ref.watch(recipeScaleProvider(recipeId));
  final system = ref.watch(recipeUnitSystemProvider(recipeId));
  final jarred = written.garlic && ref.watch(jarredGarlicControllerProvider);
  Amount shown(Amount amount) => shownAmount(
    amount,
    factor: factor,
    system: system,
    asJarredGarlic: jarred,
  );
  final upTo = written.upTo;
  return (
    amount: shown(written.amount),
    upTo: upTo == null ? null : shown(upTo),
  );
}

/// One line's ginger root as minced ginger, at the current scale and in
/// this recipe's unit system: "1 knob ginger" is about 1 Tbsp. Null while
/// loading, once the line is gone, or for any line that isn't ginger root
/// counted in knobs, inches, or inch-long pieces.
@riverpod
LineAmount? mincedGinger(Ref ref, RecipeId recipeId, IngredientLineId lineId) {
  final written = ref.watch(
    ingredientLineProvider(recipeId, lineId).select((line) {
      final quantity = line?.quantity;
      if (line == null || quantity == null) return null;
      final inches = gingerRootInches(
        name: line.name ?? line.rawText,
        unit: line.unit,
        countWord: line.countWord,
      );
      if (inches == null) return null;
      final quantityMax = line.quantityMax;
      return (
        amount: Amount(quantity, line.unit).asMincedGinger(inches),
        upTo: quantityMax == null
            ? null
            : Amount(quantityMax, line.unit).asMincedGinger(inches),
      );
    }),
  );
  if (written == null) return null;
  final factor = ref.watch(recipeScaleProvider(recipeId));
  final system = ref.watch(recipeUnitSystemProvider(recipeId));
  Amount shown(Amount amount) =>
      shownAmount(amount, factor: factor, system: system);
  final upTo = written.upTo;
  return (
    amount: shown(written.amount),
    upTo: upTo == null ? null : shown(upTo),
  );
}

/// How much one serving takes of a line written per serving, "4 slices
/// bread per serving", in this recipe's unit system. The line's own amount
/// is for the whole batch: 8 slices for 2 servings. Scaling makes more
/// servings, not bigger ones, so this stays the same. Null while loading,
/// once the line is gone, and for lines not written per serving.
@riverpod
LineAmount? perServingAmount(
  Ref ref,
  RecipeId recipeId,
  IngredientLineId lineId,
) {
  final written = ref.watch(
    ingredientLineProvider(recipeId, lineId).select((line) {
      final quantity = line?.quantity;
      if (line == null || quantity == null || !isPerServing(line.rawText)) {
        return null;
      }
      return (
        quantity: quantity,
        quantityMax: line.quantityMax,
        unit: line.unit,
      );
    }),
  );
  if (written == null) return null;
  final servings = ref.watch(
    recipeProvider(recipeId).select((recipe) => recipe.value?.servings),
  );
  if (servings == null || servings <= Quantity.zero) return null;
  final system = ref.watch(recipeUnitSystemProvider(recipeId));
  Amount shown(Quantity quantity) => shownAmount(
    Amount(quantity / servings, written.unit),
    factor: Quantity.one,
    system: system,
  );
  final max = written.quantityMax;
  return (
    amount: shown(written.quantity),
    upTo: max == null ? null : shown(max),
  );
}

/// An amount as the recipe has it, shown at [factor] in [system]: exactly
/// as written until scaled or converted, then rounded to something people
/// can measure. Cooking mode shows amounts in steps the same way.
///
/// With [asJarredGarlic], the amount is a count of garlic cloves shown as
/// teaspoons of jarred garlic, always rounded, so 6 cloves show as 1 Tbsp.
Amount shownAmount(
  Amount written, {
  required Quantity factor,
  required UnitSystem system,
  bool asJarredGarlic = false,
}) {
  if (asJarredGarlic) {
    return written.asJarredGarlic.scaled(factor).measurableIn(system);
  }
  return factor == Quantity.one && system == .original
      ? written
      : written.scaled(factor).measurableIn(system);
}
