import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/features/recipe/application/ingredient_plan.dart';
import 'package:sousvite/features/recipe/presentation/ingredients_section.dart';

import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';

void main() {
  const recipeId = RecipeId('r1');
  final onion = RecipeFixtures.line(
    'onion',
    sortKey: 'a',
    quantity: Quantity.one,
    name: 'onion',
    rawText: '1 onion, chopped',
  );
  final oil = RecipeFixtures.line(
    'oil',
    sortKey: 'b',
    quantity: Quantity(2),
    unit: Unit.tablespoon,
    name: 'olive oil',
  );
  final carrots = RecipeFixtures.line(
    'carrots',
    sortKey: 'c',
    quantity: Quantity(2),
    name: 'carrots',
  );
  final salt = RecipeFixtures.line('salt', sortKey: 'd', name: 'salt');

  Future<IngredientPlan?> plan(List<RecipeStep> steps) async {
    final repository = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe(),
        lines: [onion, oil, carrots, salt],
        stepSections: [RecipeFixtures.stepSection('prep', sortKey: 'a')],
        steps: steps,
      );
    final container = ProviderContainer.test(
      overrides: [recipeRepositoryProvider.overrideWithValue(repository)],
    );
    final provider = ingredientPlanProvider(recipeId);
    container.listen(provider, (_, _) {});
    for (var i = 0; i < 10 && container.read(provider).isLoading; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    return container.read(provider).requireValue;
  }

  group('ingredientPlan', () {
    test('groups lines by the step that first uses them', () async {
      final result = await plan([
        RecipeFixtures.step(
          's1',
          sortKey: 'a',
          text: 'Heat the olive oil. Add the onion.',
        ),
        RecipeFixtures.step(
          's2',
          sortKey: 'b',
          text: 'Add the carrots and more onion.',
        ),
      ]);

      expect(result!.steps, [
        const StepIngredients(
          stepId: RecipeStepId('s1'),
          number: 1,
          lineIds: [IngredientLineId('oil'), IngredientLineId('onion')],
        ),
        const StepIngredients(
          stepId: RecipeStepId('s2'),
          number: 2,
          lineIds: [IngredientLineId('carrots')],
        ),
      ]);
      expect(result.otherLineIds, [const IngredientLineId('salt')]);
    });

    test('lists prep from the line, then from its step', () async {
      final result = await plan([
        RecipeFixtures.step(
          's1',
          text: 'Peel and slice the carrots. Fry the onion in the olive oil.',
        ),
      ]);

      expect(result!.prep, [
        const PrepIngredient(
          lineId: IngredientLineId('onion'),
          actions: [PrepAction.chop],
        ),
        const PrepIngredient(
          lineId: IngredientLineId('carrots'),
          actions: [PrepAction.peel, PrepAction.slice],
        ),
      ]);
    });

    test('numbers steps through the recipe, skipping none', () async {
      final result = await plan([
        RecipeFixtures.step('s1', sectionId: 'prep', text: 'Preheat.'),
        RecipeFixtures.step('s2', sectionId: 'prep', text: 'Add the salt.'),
        RecipeFixtures.step('s3', sectionId: 'prep', text: 'Add the carrots.'),
      ]);

      expect(result!.steps.single.number, 3);
    });

    test('is null when no step mentions a line', () async {
      expect(await plan([RecipeFixtures.step('s1', text: 'Mix.')]), isNull);
      expect(await plan(const []), isNull);
    });
  });

  group('firstSentence', () {
    test('ends at the first full stop, question, or line break', () {
      expect(firstSentence('Heat the oil. Add the onion.'), 'Heat the oil.');
      expect(firstSentence('Ready? Go.'), 'Ready?');
      expect(firstSentence('Whisk\nthen fold'), 'Whisk');
      expect(firstSentence('  Bake at 3.5 hours  '), 'Bake at 3.5 hours');
    });
  });
}
