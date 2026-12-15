import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/features/recipe/presentation/per_serving_hint.dart';

import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/fake_user_recipe_prefs_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';
import '../../../helpers/helpers.dart';
import '../../settings/fakes.dart' show FakeAppSettingsRepository;

void main() {
  const recipeId = RecipeId('r1');
  const lineId = IngredientLineId('bread');

  Future<void> pumpHint(WidgetTester tester, IngredientLine line) async {
    final recipes = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe(servings: Quantity(2)),
        lines: [line],
      );
    await tester.pumpApp(
      const PerServingHint(recipeId: recipeId, lineId: lineId),
      overrides: [
        recipeRepositoryProvider.overrideWithValue(recipes),
        userRecipePrefsRepositoryProvider.overrideWithValue(
          FakeUserRecipePrefsRepository(),
        ),
        appSettingsRepositoryProvider.overrideWithValue(
          FakeAppSettingsRepository(),
        ),
      ],
    );
    await tester.pumpAndSettle();
  }

  testWidgets('says how much one serving takes', (tester) async {
    await pumpHint(
      tester,
      RecipeFixtures.line(
        'bread',
        quantity: Quantity(8),
        countWord: 'slice',
        name: 'bread',
        rawText: '4 slices bread per serving',
      ),
    );

    expect(find.text('4\u00a0slices per serving'), findsOneWidget);
  });

  testWidgets('shows nothing for a line for the whole recipe', (tester) async {
    await pumpHint(
      tester,
      RecipeFixtures.line(
        'bread',
        quantity: Quantity(8),
        countWord: 'slice',
        name: 'bread',
        rawText: '8 slices bread',
      ),
    );

    expect(find.textContaining('per serving'), findsNothing);
  });
}
