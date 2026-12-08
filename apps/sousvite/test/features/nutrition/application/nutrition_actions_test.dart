import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/features/nutrition/application/food_choice.dart';
import 'package:sousvite/features/nutrition/application/nutrition_actions.dart';

import '../fakes.dart';

typedef _F = NutritionFixtures;

void main() {
  group(NutritionActions, () {
    late FakeFoodRepository foods;
    late FakeUserRecipePrefsRepository prefs;
    late NutritionActions actions;
    final line = _F.line('l1');

    setUp(() {
      foods = FakeFoodRepository();
      prefs = FakeUserRecipePrefsRepository();
      actions = NutritionActions(
        foods: foods,
        prefs: prefs,
        newId: () => 'new',
      );
    });

    test('matches a saved food, confirmed by the user', () async {
      final oats = _F.food('oats');

      await actions.chooseFood(line, SavedFoodChoice(oats), gramWeight: 80);

      final match = foods.matches.values.single;
      expect(match.id, const NutritionMatchId('new'));
      expect(match.ingredientLineId, line.id);
      expect(match.foodId, oats.id);
      expect(match.gramWeight, 80);
      expect(match.userConfirmed, isTrue);
      expect(foods.foods, isEmpty);
    });

    test('caches an online food and replaces the current match', () async {
      final bar = _F.food('bar', source: NutritionSource.openFoodFacts);
      final current = _F.match('l1', 'oats', 80);
      await foods.saveMatch(current);

      await actions.chooseFood(
        line,
        OnlineFoodChoice((food: bar, nutrients: const [], portions: const [])),
        gramWeight: 40,
        current: current,
      );

      expect(foods.foods[bar.id], bar);
      final match = foods.matches.values.single;
      expect(match.id, current.id);
      expect(match.source, NutritionSource.openFoodFacts);
    });

    test(
      'matches a scanned food, weighing the line with its serving',
      () async {
        final butter = _F.packaged('peanut butter', servingGrams: 32);

        final matched = await actions.matchScannedFood(
          _F.line('l1', quantity: Quantity(2)),
          butter,
        );

        expect(matched, isTrue);
        expect(foods.foods[butter.food.id], butter.food);
        final match = foods.matches.values.single;
        expect(match.foodId, butter.food.id);
        expect(match.source, NutritionSource.openFoodFacts);
        // Two servings of 32 g.
        expect(match.gramWeight, 64);
        expect(match.userConfirmed, isTrue);
      },
    );

    test('weighs a scanned food as the user says', () async {
      final tofu = _F.packaged('tofu', servingGrams: 91);

      final matched = await actions.matchScannedFood(
        _F.line('l1', quantity: Quantity(1)),
        tofu,
        grams: 397,
      );

      expect(matched, isTrue);
      expect(foods.matches.values.single.gramWeight, 397);
    });

    test('caches a scanned food it cannot weigh, leaving the line', () async {
      final butter = _F.packaged('peanut butter');

      final matched = await actions.matchScannedFood(line, butter);

      expect(matched, isFalse);
      expect(foods.foods[butter.food.id], butter.food);
      expect(foods.portions[butter.food.id], isEmpty);
      expect(foods.matches, isEmpty);
    });

    test(
      "remembers a scanned package as one of the line's container",
      () async {
        final beans = _F.packaged('beans', servingGrams: 130);
        final oneCan = _F
            .line('l1', quantity: Quantity.one)
            .copyWith(rawText: '1 can beans', countWord: 'can');

        final matched = await actions.matchScannedFood(
          oneCan,
          beans,
          packageGrams: 425,
        );

        expect(matched, isTrue);
        expect(foods.matches.values.single.gramWeight, 425);
        expect(foods.portions[beans.food.id]!.map((p) => p.description), [
          '1 can',
          '',
        ]);

        await actions.matchScannedFood(
          line,
          beans,
          grams: 10,
          packageGrams: 400,
        );
        expect(foods.portions[beans.food.id]!.first.description, '1 package');
      },
    );

    group('reweigh', () {
      final oats = _F.food('oats');
      final match = _F.match('l1', 'oats', 80);

      setUp(() async {
        foods.addFood(oats);
        await foods.saveMatch(match);
      });

      test('weighs the new amount', () async {
        final kept = await actions.reweigh(
          _F.line('l1', quantity: Quantity(100), unit: .gram),
          match,
        );

        expect(kept, isTrue);
        expect(foods.matches[match.id]!.gramWeight, 100);
      });

      test('leaves an unchanged weight alone', () async {
        await actions.reweigh(
          _F.line('l1', quantity: Quantity(80), unit: .gram),
          match,
        );

        expect(foods.matches[match.id], match);
      });

      test('removes a match it cannot weigh', () async {
        final kept = await actions.reweigh(
          _F.line('l1', quantity: Quantity.one).copyWith(countWord: 'can'),
          match,
        );

        expect(kept, isFalse);
        expect(foods.matches, isEmpty);
      });
    });

    test('remembers what a container of a saved food weighs', () async {
      final oats = _F.food('oats');
      foods.addFood(oats, per100g: {'208': 380});

      await actions.rememberContainer(oats.id, word: 'bag', grams: 900);
      await actions.rememberContainer(oats.id, word: 'bag', grams: 1000);
      await actions.rememberContainer(
        const FoodId('gone'),
        word: 'bag',
        grams: 1,
      );

      final portion = foods.portions[oats.id]!.single;
      expect(portion.description, '1 bag');
      expect(portion.gramWeight, 1000);
      expect(foods.nutrients[oats.id], hasLength(1));
      expect(foods.foods.keys, [oats.id]);
    });

    test('corrects the weight and removes a match', () async {
      final match = _F.match('l1', 'oats', 80);
      await foods.saveMatch(match);

      await actions.setGramWeight(match, 90);
      expect(foods.matches[match.id]!.gramWeight, 90);
      expect(foods.matches[match.id]!.userConfirmed, isTrue);

      await actions.removeMatch(match);
      expect(foods.matches, isEmpty);
    });

    test('remembers the serving count, keeping other settings', () async {
      await actions.setServings(_F.recipeId, Quantity(6));
      expect(prefs.prefs[_F.recipeId]!.servings, Quantity(6));

      await prefs.savePrefs(
        prefs.prefs[_F.recipeId]!.copyWith(unitSystem: UnitSystem.metric),
      );
      await actions.setServings(
        _F.recipeId,
        Quantity(2),
        current: prefs.prefs[_F.recipeId],
      );

      expect(
        prefs.prefs[_F.recipeId],
        UserRecipePrefs(
          recipeId: _F.recipeId,
          servings: Quantity(2),
          unitSystem: UnitSystem.metric,
        ),
      );
    });

    test('is provided with the repositories', () {
      final container = ProviderContainer.test(
        overrides: [
          foodRepositoryProvider.overrideWithValue(foods),
          userRecipePrefsRepositoryProvider.overrideWithValue(prefs),
        ],
      );

      expect(container.read(nutritionActionsProvider), isA<NutritionActions>());
    });
  });
}
