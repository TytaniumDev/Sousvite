import 'package:domain/domain.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/app/services/nutrition_api.dart';
import 'package:sousvite/features/nutrition/application/food_choice.dart';
import 'package:sousvite/features/nutrition/application/nutrition_math.dart';
import 'package:uuid/uuid.dart';

part 'nutrition_actions.g.dart';

/// Changes to a recipe's nutrition: matches and serving size. Screens call
/// these from callbacks with `ref.read(nutritionActionsProvider)`.
class NutritionActions({
  required final FoodRepository foods,
  required final UserRecipePrefsRepository prefs,

  /// Makes a new unique id.
  required final String Function() newId,
}) {
  /// How much [line] weighs as [choice], from the food's household
  /// portions, or null when its amount can't be converted.
  Future<double?> estimateWeight(
    IngredientLine line,
    FoodChoice choice,
  ) async => estimateGrams(line, switch (choice) {
    OnlineFoodChoice(:final online) => online.portions,
    SavedFoodChoice(:final food) => await foods.getPortions(food.id),
  }, foodName: choice.food.name);

  /// Matches [line] to the food in [choice], weighing [gramWeight] grams.
  /// Replaces the line's [current] match, if any. A food found online is
  /// cached first, so the recipe keeps working offline.
  Future<void> chooseFood(
    IngredientLine line,
    FoodChoice choice, {
    required double gramWeight,
    NutritionMatch? current,
  }) async {
    if (choice case OnlineFoodChoice(:final online)) {
      await foods.saveFood(
        online.food,
        nutrients: online.nutrients,
        portions: online.portions,
      );
    }
    await foods.saveMatch(
      NutritionMatch(
        id: current?.id ?? NutritionMatchId(newId()),
        ingredientLineId: line.id,
        foodId: choice.food.id,
        source: choice.food.source,
        gramWeight: gramWeight,
        userConfirmed: true,
      ),
    );
  }

  /// Matches [line] to [food], which the user scanned from its package,
  /// weighing [grams] when the user said how much they used, else the
  /// line's amount with the food's label serving. Without an amount it can
  /// weigh, the line stays unmatched and only the food is
  /// cached, so it can still be picked when fixing the match, and its
  /// [current] match stays. Replaces [current] otherwise. Returns whether
  /// the line was matched.
  ///
  /// [packageGrams], what the whole package weighs, is remembered with the
  /// food as one of the line's container ("1 can"), else "1 package", so
  /// lines counting packages can be weighed.
  Future<bool> matchScannedFood(
    IngredientLine line,
    OnlineFood food, {
    double? grams,
    double? packageGrams,
    NutritionMatch? current,
  }) async {
    final scanned = switch (packageGrams) {
      final packageGrams? when packageGrams > 0 => (
        food: food.food,
        nutrients: food.nutrients,
        portions: withPortion(
          food.portions,
          packagePortion(
            food.food.id,
            word: containerWord(line.countWord) ?? defaultContainerWord,
            grams: packageGrams,
          ),
        ),
      ),
      _ => food,
    };
    final choice = OnlineFoodChoice(scanned);
    grams ??= await estimateWeight(line, choice);
    if (grams == null || grams <= 0) {
      await foods.saveFood(
        scanned.food,
        nutrients: scanned.nutrients,
        portions: scanned.portions,
      );
      return false;
    }
    await chooseFood(line, choice, gramWeight: grams, current: current);
    return true;
  }

  /// Weighs [line] again for its [match], after its amount changed, so
  /// "1 can" no longer counts the 130 g it said before. When the new
  /// amount can't be weighed the match is removed, so the line is flagged
  /// instead of counted at the old weight. Returns whether the line is
  /// still matched.
  Future<bool> reweigh(IngredientLine line, NutritionMatch match) async {
    final (food, portions) = await (
      foods.getFood(match.foodId),
      foods.getPortions(match.foodId),
    ).wait;
    final grams = estimateGrams(line, portions, foodName: food?.name);
    if (grams == null || grams <= 0) {
      await removeMatch(match);
      return false;
    }
    if (grams != match.gramWeight) {
      await foods.saveMatch(match.copyWith(gramWeight: grams));
    }
    return true;
  }

  /// Remembers that one [word] ("can") of the saved food [foodId] weighs
  /// [grams], so lines counting that container can be weighed.
  Future<void> rememberContainer(
    FoodId foodId, {
    required String word,
    required double grams,
  }) async {
    final (food, nutrients, portions) = await (
      foods.getFood(foodId),
      foods.getNutrients(foodId),
      foods.getPortions(foodId),
    ).wait;
    if (food == null) return;
    await foods.saveFood(
      food,
      nutrients: nutrients,
      portions: withPortion(
        portions,
        packagePortion(foodId, word: word, grams: grams),
      ),
    );
  }

  /// Corrects how much a matched line weighs.
  Future<void> setGramWeight(NutritionMatch match, double gramWeight) => foods
      .saveMatch(match.copyWith(gramWeight: gramWeight, userConfirmed: true));

  /// Leaves a line unmatched, so it is flagged instead of guessed.
  Future<void> removeMatch(NutritionMatch match) => foods.deleteMatch(match.id);

  /// Remembers how many servings [recipeId]'s nutrition divides into.
  Future<void> setServings(
    RecipeId recipeId,
    Quantity servings, {
    UserRecipePrefs? current,
  }) => prefs.savePrefs(
    current?.copyWith(servings: servings) ??
        UserRecipePrefs(recipeId: recipeId, servings: servings),
  );
}

@riverpod
NutritionActions nutritionActions(Ref ref) => NutritionActions(
  foods: ref.watch(foodRepositoryProvider),
  prefs: ref.watch(userRecipePrefsRepositoryProvider),
  newId: const Uuid().v4,
);
