import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/app/services/nutrition_api.dart';
import 'package:sousvite/features/nutrition/presentation/barcode_camera.dart';
import 'package:sousvite/features/nutrition/presentation/fix_nutrition_dialog.dart';

import '../../../helpers/helpers.dart';
import '../fakes.dart';

typedef _F = NutritionFixtures;

void main() {
  const milk = IngredientLineId('milk');
  final oatMilk = _F.packaged('Oat Milk', servingGrams: 240);
  late FakeRecipeRepository recipes;
  late FakeFoodRepository foods;

  /// Shows the mark under the milk line, which has no match. The camera
  /// reads the oat milk's barcode, a 1 kg carton.
  Future<void> pumpMark(WidgetTester tester) async {
    recipes = FakeRecipeRepository();
    foods = FakeFoodRepository();
    await recipes.saveRecipe(_F.recipe());
    await recipes.saveIngredientLine(
      _F.line('milk', quantity: Quantity.one, unit: Unit.cup),
    );
    await tester.pumpApp(
      const Scaffold(
        body: MissingNutritionMark(recipeId: _F.recipeId, lineId: milk),
      ),
      overrides: [
        recipeRepositoryProvider.overrideWithValue(recipes),
        foodRepositoryProvider.overrideWithValue(foods),
        userRecipePrefsRepositoryProvider.overrideWithValue(
          FakeUserRecipePrefsRepository(),
        ),
        nutritionApiProvider.overrideWithValue(
          FakeNutritionApi(
            const [],
            barcodes: {'oat': oatMilk},
            packageGrams: {'oat': 1000},
          ),
        ),
        barcodeCameraProvider.overrideWithValue(
          (onBarcode) => TextButton(
            onPressed: () => onBarcode('oat'),
            child: const Text('Camera'),
          ),
        ),
      ],
    );
    await tester.pumpAndSettle();
  }

  Future<void> openFix(WidgetTester tester) async {
    await tester.tap(find.text('No nutrition · Fix'));
    await tester.pumpAndSettle();
  }

  testWidgets('names the ingredient for screen readers', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpMark(tester);

    expect(find.bySemanticsLabel('Fix nutrition for milk'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('offers to scan or search, and closes', (tester) async {
    await pumpMark(tester);
    await openFix(tester);

    expect(find.text('milk'), findsOneWidget);
    expect(find.text('Not counted in the totals'), findsOneWidget);
    expect(find.text('Scan the package'), findsOneWidget);
    expect(find.text('Search all foods'), findsOneWidget);

    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Scan the package'), findsNothing);
  });

  testWidgets('matches the scanned package in the amount used', (tester) async {
    await pumpMark(tester);
    await openFix(tester);

    await tester.tap(find.text('Scan the package'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Camera'));
    await tester.pumpAndSettle();
    expect(find.text('How much did you use?'), findsOneWidget);
    // A line already in the recipe keeps its name.
    expect(find.text('Name in the recipe'), findsNothing);

    await tester.tap(find.text('Whole package'));
    await tester.pump();
    expect(find.text('1 package, 1000 g'), findsOneWidget);
    expect(find.text('Counts 1000 g in nutrition'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Use'));
    await tester.pumpAndSettle();

    final match = foods.matches.values.single;
    expect(match.ingredientLineId, milk);
    expect(match.foodId, oatMilk.food.id);
    expect(match.gramWeight, 1000);
    expect(foods.foods[oatMilk.food.id], oatMilk.food);
  });

  testWidgets('leaves the line as it was when the amount is cancelled', (
    tester,
  ) async {
    await pumpMark(tester);
    await openFix(tester);
    await tester.tap(find.text('Scan the package'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Camera'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(foods.matches, isEmpty);
  });

  testWidgets('searches every food', (tester) async {
    await pumpMark(tester);
    await openFix(tester);

    await tester.tap(find.text('Search all foods'));
    await tester.pumpAndSettle();

    expect(find.text('Change match'), findsOneWidget);
  });
}
