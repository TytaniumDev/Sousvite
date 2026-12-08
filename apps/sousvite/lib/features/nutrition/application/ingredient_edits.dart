import 'package:clock/clock.dart';
import 'package:domain/domain.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/app/services/nutrition_api.dart';
import 'package:sousvite/features/nutrition/application/nutrition_actions.dart';
import 'package:sousvite/features/nutrition/application/nutrition_math.dart';

part 'ingredient_edits.g.dart';

/// Changes made to one ingredient line from the recipe page, outside the
/// editor: its amount and name, and the food its nutrition comes from.
/// Each one is saved at once.
class IngredientEdits({
  required final RecipeRepository recipes,
  required final NutritionActions nutrition,
}) {
  /// Saves [after], an edit of [before], and keeps its [match] in step:
  /// a new amount is weighed again, or weighs [grams] when the user typed
  /// what it weighs. A count of containers ("1 can") typed in grams
  /// remembers what one container of the food weighs, so the next "1 can"
  /// weighs itself.
  Future<void> saveLine(
    IngredientLine before,
    IngredientLine after, {
    NutritionMatch? match,
    double? grams,
  }) async {
    if (after != before) await _save(after);
    if (match == null) return;
    if (grams != null && grams > 0) {
      await nutrition.setGramWeight(match, grams);
      await _rememberContainer(after, match.foodId, grams);
    } else if (amountChanged(before, after)) {
      await nutrition.reweigh(after, match);
    }
  }

  /// Saves [after], an edit of [before], and matches it to [product],
  /// scanned from its package, weighing [grams], in place of [current].
  Future<void> saveScan(
    IngredientLine before,
    IngredientLine after,
    ScannedProduct product, {
    required double grams,
    NutritionMatch? current,
  }) async {
    if (after != before) await _save(after);
    await nutrition.matchScannedFood(
      after,
      product.food,
      grams: grams,
      packageGrams: product.packageGrams,
      current: current,
    );
  }

  Future<void> _save(IngredientLine line) async {
    await recipes.saveIngredientLine(line);
    if (await recipes.getRecipe(line.recipeId) case final recipe?) {
      await recipes.saveRecipe(recipe.copyWith(updatedAt: clock.now()));
    }
  }

  Future<void> _rememberContainer(
    IngredientLine line,
    FoodId foodId,
    double grams,
  ) async {
    final word = containerWord(line.countWord);
    final quantity = line.quantity;
    if (word == null || quantity == null || line.quantityMax != null) return;
    if (quantity <= Quantity.zero) return;
    await nutrition.rememberContainer(
      foodId,
      word: word,
      grams: grams / quantity.toDouble(),
    );
  }
}

@riverpod
IngredientEdits ingredientEdits(Ref ref) => IngredientEdits(
  recipes: ref.watch(recipeRepositoryProvider),
  nutrition: ref.watch(nutritionActionsProvider),
);
