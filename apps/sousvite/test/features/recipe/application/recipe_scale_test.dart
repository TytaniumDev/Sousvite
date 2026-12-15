import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/features/recipe/application/recipe_data.dart';
import 'package:sousvite/features/recipe/application/recipe_scale.dart';
import 'package:sousvite/features/recipe/application/recipe_units.dart';
import 'package:sousvite/features/settings/settings.dart';

import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/fake_user_recipe_prefs_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';
import '../../settings/fakes.dart';

void main() {
  const recipeId = RecipeId('r1');
  const lineId = IngredientLineId('l1');
  late ProviderContainer container;

  setUp(() async {
    final repository = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe(servings: Quantity(4)),
        lines: [
          RecipeFixtures.line(
            'l1',
            quantity: Quantity(3, 4),
            quantityMax: Quantity(1),
            unit: Unit.cup,
          ),
          RecipeFixtures.line('l2', name: 'salt'),
          RecipeFixtures.line(
            'garlic',
            quantity: Quantity(6),
            countWord: 'clove',
            name: 'garlic',
          ),
          RecipeFixtures.line(
            'ginger',
            quantity: Quantity(1),
            quantityMax: Quantity(2),
            countWord: 'knob',
            name: 'ginger',
          ),
          RecipeFixtures.line(
            'bread',
            quantity: Quantity(16),
            countWord: 'slice',
            name: 'bread',
            rawText: '4 slices bread per serving',
          ),
          RecipeFixtures.line(
            'oil',
            quantity: Quantity(4),
            quantityMax: Quantity(8),
            unit: Unit.teaspoon,
            name: 'oil',
            rawText: '1-2 tsp oil per serving',
          ),
        ],
      );
    container =
        ProviderContainer.test(
            overrides: [
              recipeRepositoryProvider.overrideWithValue(repository),
              userRecipePrefsRepositoryProvider.overrideWithValue(
                FakeUserRecipePrefsRepository(),
              ),
              appSettingsRepositoryProvider.overrideWithValue(
                FakeAppSettingsRepository(),
              ),
            ],
          )
          ..listen(recipeProvider(recipeId), (_, _) {})
          ..listen(jarredGarlicControllerProvider, (_, _) {})
          ..listen(ingredientLinesProvider(recipeId), (_, _) {});
    await container.read(recipeProvider(recipeId).future);
    await container.read(ingredientLinesProvider(recipeId).future);
  });

  RecipeScale scale() => container.read(recipeScaleProvider(recipeId).notifier);

  group(RecipeScale, () {
    test('starts at the recipe as written', () {
      expect(container.read(recipeScaleProvider(recipeId)), Quantity.one);
      expect(container.read(scaledServingsProvider(recipeId)), Quantity(4));
    });

    test('scales by a multiplier and ignores non-positive ones', () {
      scale().scaleBy(Quantity(2));
      expect(container.read(scaledServingsProvider(recipeId)), Quantity(8));

      scale()
        ..scaleBy(Quantity.zero)
        ..scaleBy(Quantity(-1));
      expect(container.read(recipeScaleProvider(recipeId)), Quantity(2));

      scale().reset();
      expect(container.read(recipeScaleProvider(recipeId)), Quantity.one);
    });

    test('scales to a number of servings', () {
      scale().scaleToServings(Quantity(6), from: Quantity(4));
      expect(container.read(recipeScaleProvider(recipeId)), Quantity(3, 2));
      expect(container.read(scaledServingsProvider(recipeId)), Quantity(6));
    });

    test('shows amounts as written until scaled or converted', () {
      expect(container.read(lineAmountProvider(recipeId, lineId)), (
        amount: Amount(Quantity(3, 4), Unit.cup),
        upTo: Amount(Quantity(1), Unit.cup),
      ));
      expect(
        container.read(
          lineAmountProvider(recipeId, const IngredientLineId('l2')),
        ),
        isNull,
      );
      expect(
        container.read(
          lineAmountProvider(recipeId, const IngredientLineId('gone')),
        ),
        isNull,
      );
    });

    test('scales line amounts exactly', () {
      scale().scaleToServings(Quantity(12), from: Quantity(4));
      expect(container.read(lineAmountProvider(recipeId, lineId)), (
        amount: Amount(Quantity(9, 4), Unit.cup),
        upTo: Amount(Quantity(3), Unit.cup),
      ));
    });

    test('converts line amounts to the chosen unit system', () async {
      container.listen(recipePrefsProvider(recipeId), (_, _) {});
      await container
          .read(recipeUnitSystemProvider(recipeId).notifier)
          .select(UnitSystem.metric);
      await container.pump();
      await container.pump();

      final shown = container.read(lineAmountProvider(recipeId, lineId));
      expect(shown?.amount.unit, Unit.milliliter);
      expect(shown?.upTo?.unit, Unit.milliliter);
    });
  });

  group('jarred garlic', () {
    const garlic = IngredientLineId('garlic');

    LineAmount? shown() => container.read(lineAmountProvider(recipeId, garlic));

    test('shows cloves until it is turned on', () {
      expect(shown(), (amount: Amount(Quantity(6), null), upTo: null));
    });

    test('shows cloves as rounded spoons of jarred garlic', () async {
      await container.read(jarredGarlicControllerProvider.notifier).toggle();

      // 6 cloves are 3 tsp, which rounds to 1 Tbsp.
      expect(shown(), (
        amount: const Amount(Quantity.one, Unit.tablespoon),
        upTo: null,
      ));

      scale().scaleBy(Quantity(1, 2));
      expect(shown(), (
        amount: Amount(Quantity(3, 2), Unit.teaspoon),
        upTo: null,
      ));
    });

    test('leaves other lines as they are', () async {
      await container.read(jarredGarlicControllerProvider.notifier).toggle();

      expect(container.read(lineAmountProvider(recipeId, lineId)), (
        amount: Amount(Quantity(3, 4), Unit.cup),
        upTo: Amount(Quantity(1), Unit.cup),
      ));
    });

    test('converts jarred garlic to the chosen unit system', () async {
      container.listen(recipePrefsProvider(recipeId), (_, _) {});
      await container.read(jarredGarlicControllerProvider.notifier).toggle();
      await container
          .read(recipeUnitSystemProvider(recipeId).notifier)
          .select(UnitSystem.metric);
      await container.pump();
      await container.pump();

      expect(shown()?.amount.unit, Unit.milliliter);
    });
  });

  group('minced ginger', () {
    LineAmount? minced(String id) =>
        container.read(mincedGingerProvider(recipeId, IngredientLineId(id)));

    test('shows knobs of ginger as tablespoons of minced ginger', () {
      expect(minced('ginger'), (
        amount: const Amount(Quantity.one, Unit.tablespoon),
        upTo: Amount(Quantity(2), Unit.tablespoon),
      ));
    });

    test('follows the scale and the unit system', () async {
      scale().scaleBy(Quantity(1, 2));
      expect(minced('ginger')?.amount, Amount(Quantity(3, 2), Unit.teaspoon));

      scale().reset();
      container.listen(recipePrefsProvider(recipeId), (_, _) {});
      await container
          .read(recipeUnitSystemProvider(recipeId).notifier)
          .select(UnitSystem.metric);
      await container.pump();
      await container.pump();
      expect(minced('ginger')?.amount.unit, Unit.milliliter);
    });

    test('is null for any other line', () {
      expect(minced('l1'), isNull);
      expect(minced('l2'), isNull);
      expect(minced('garlic'), isNull);
      expect(minced('gone'), isNull);
    });
  });

  group('per serving', () {
    LineAmount? perServing(String id) => container.read(
      perServingAmountProvider(recipeId, IngredientLineId(id)),
    );

    test('divides a line written per serving by the servings', () {
      expect(perServing('bread'), (
        amount: Amount(Quantity(4), null),
        upTo: null,
      ));
      expect(perServing('oil'), (
        amount: const Amount(Quantity.one, Unit.teaspoon),
        upTo: Amount(Quantity(2), Unit.teaspoon),
      ));
    });

    test('stays the same when scaled, which makes more servings', () {
      scale().scaleBy(Quantity(2));
      expect(perServing('bread')?.amount, Amount(Quantity(4), null));
    });

    test('is null for any other line', () {
      expect(perServing('l1'), isNull);
      expect(perServing('l2'), isNull);
      expect(perServing('gone'), isNull);
    });
  });

  test('ignores a recipe with no servings to scale from', () {
    container
        .read(recipeScaleProvider(recipeId).notifier)
        .scaleToServings(Quantity(2), from: Quantity.zero);
    expect(container.read(recipeScaleProvider(recipeId)), Quantity.one);
  });

  test('has no scaled servings before the recipe loads', () {
    final empty = ProviderContainer.test(
      overrides: [
        recipeRepositoryProvider.overrideWithValue(FakeRecipeRepository()),
      ],
    );
    expect(empty.read(scaledServingsProvider(recipeId)), isNull);
  });
}
