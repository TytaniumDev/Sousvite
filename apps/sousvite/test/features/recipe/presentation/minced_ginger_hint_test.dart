import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/features/recipe/application/recipe_scale.dart';
import 'package:sousvite/features/recipe/presentation/minced_ginger_hint.dart';

import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/fake_user_recipe_prefs_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';
import '../../../helpers/helpers.dart';
import '../../settings/fakes.dart' show FakeAppSettingsRepository;

void main() {
  const recipeId = RecipeId('r1');
  const lineId = IngredientLineId('ginger');

  Future<void> pumpHint(
    WidgetTester tester,
    IngredientLine line, {
    Quantity? scale,
  }) async {
    final recipes = FakeRecipeRepository()
      ..seed(recipe: RecipeFixtures.recipe(), lines: [line]);
    await tester.pumpApp(
      const MincedGingerHint(recipeId: recipeId, lineId: lineId),
      overrides: [
        recipeRepositoryProvider.overrideWithValue(recipes),
        userRecipePrefsRepositoryProvider.overrideWithValue(
          FakeUserRecipePrefsRepository(),
        ),
        appSettingsRepositoryProvider.overrideWithValue(
          FakeAppSettingsRepository(),
        ),
        if (scale != null)
          recipeScaleProvider(recipeId).overrideWithBuild((_, _) => scale),
      ],
    );
    await tester.pumpAndSettle();
  }

  testWidgets('names a range in one unit once', (tester) async {
    await pumpHint(
      tester,
      RecipeFixtures.line(
        'ginger',
        quantity: Quantity.one,
        quantityMax: Quantity(2),
        countWord: 'inch',
        name: 'fresh ginger',
      ),
    );

    expect(find.text('About 1–2 Tbsp minced'), findsOneWidget);
  });

  testWidgets('names both units of a range across units', (tester) async {
    await pumpHint(
      tester,
      RecipeFixtures.line(
        'ginger',
        quantity: Quantity.one,
        quantityMax: Quantity(2),
        countWord: 'knob',
        name: 'ginger',
      ),
      scale: Quantity(1, 2),
    );

    expect(find.text('About 1 ½ tsp–1 Tbsp minced'), findsOneWidget);
  });

  testWidgets('shows nothing for other lines', (tester) async {
    await pumpHint(
      tester,
      RecipeFixtures.line(
        'ginger',
        quantity: Quantity.one,
        unit: Unit.tablespoon,
        name: 'minced ginger',
      ),
    );

    expect(find.textContaining('About'), findsNothing);
  });
}
