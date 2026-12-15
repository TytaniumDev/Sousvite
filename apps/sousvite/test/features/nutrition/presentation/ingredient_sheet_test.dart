import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/app/services/nutrition_api.dart';
import 'package:sousvite/features/nutrition/presentation/barcode_camera.dart';
import 'package:sousvite/features/nutrition/presentation/ingredient_sheet.dart';
import 'package:sousvite/features/nutrition/presentation/missing_nutrition_mark.dart';

import '../../../helpers/helpers.dart';
import '../fakes.dart';

typedef _F = NutritionFixtures;

void main() {
  const milk = IngredientLineId('milk');
  const beans = IngredientLineId('beans');
  final oatMilk = _F.packaged('Oat Milk', servingGrams: 240);
  final blackBeans = _F.food('black beans');
  late FakeRecipeRepository recipes;
  late FakeFoodRepository foods;

  /// Shows [body] with "1 cup milk", which has no match, and "130 g black
  /// beans", matched to black beans at 130 g. The camera reads the oat
  /// milk's barcode, a 1 kg carton.
  Future<void> pump(WidgetTester tester, Widget body) async {
    recipes = FakeRecipeRepository();
    foods = FakeFoodRepository()
      ..addFood(blackBeans, per100g: {'208': 100, '203': 10});
    await recipes.saveRecipe(_F.recipe());
    await recipes.saveIngredientLine(
      _F.line('milk', quantity: Quantity.one, unit: Unit.cup),
    );
    await recipes.saveIngredientLine(
      _F
          .line('beans', quantity: Quantity(130), unit: Unit.gram)
          .copyWith(rawText: '130 g black beans', name: 'black beans'),
    );
    await foods.saveMatch(_F.match('beans', 'black beans', 130));
    await tester.pumpApp(
      Scaffold(body: body),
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

  /// Opens the sheet for [lineId] from a button.
  Future<void> openSheet(WidgetTester tester, IngredientLineId lineId) async {
    await pump(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () => showIngredientSheet(
            context,
            recipeId: _F.recipeId,
            lineId: lineId,
          ),
          child: const Text('Open'),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }

  Finder field(String label) => find.widgetWithText(TextField, label);

  IngredientLine savedBeans() => recipes.lines[beans]!;

  Future<void> chooseUnit(WidgetTester tester, String unit) async {
    await tester.tap(
      find.byType(DropdownButtonFormField<({Unit? unit, String? countWord})>),
    );
    await tester.pumpAndSettle();
    // The menu shows only the units that fit, so it scrolls to [unit].
    final item = find.text(unit).hitTestable();
    for (var i = 0; i < 10 && item.evaluate().isEmpty; i++) {
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -100));
      await tester.pumpAndSettle();
    }
    await tester.tap(item.last);
    await tester.pumpAndSettle();
  }

  Future<void> save(WidgetTester tester) async {
    final button = find.widgetWithText(FilledButton, 'Save');
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  group('MissingNutritionMark', () {
    testWidgets('names the ingredient for screen readers', (tester) async {
      final handle = tester.ensureSemantics();
      await pump(
        tester,
        const MissingNutritionMark(recipeId: _F.recipeId, lineId: milk),
      );

      expect(find.bySemanticsLabel('Fix nutrition for milk'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('opens the sheet, which offers to scan or search', (
      tester,
    ) async {
      await pump(
        tester,
        const MissingNutritionMark(recipeId: _F.recipeId, lineId: milk),
      );
      await tester.tap(find.text('No nutrition · Fix'));
      await tester.pumpAndSettle();

      expect(find.text('Not counted in the totals'), findsOneWidget);
      expect(find.text('Scan the package'), findsOneWidget);
      expect(find.text('Search all foods'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Scan the package'), findsNothing);
    });
  });

  group('showIngredientSheet', () {
    testWidgets('shows the line in fields, and its food and nutrition', (
      tester,
    ) async {
      await openSheet(tester, beans);

      expect(field('130'), findsOneWidget);
      expect(field('black beans'), findsOneWidget);
      expect(find.text('g'), findsOneWidget);
      expect(find.text('black beans'), findsWidgets);
      expect(find.text('USDA'), findsOneWidget);
      expect(
        find.text('130 g · 130 kcal · 13 g protein · 0 g carbs · 0 g fat'),
        findsOneWidget,
      );
      // Nothing to save until something changes.
      final saveButton = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Save'),
      );
      expect(saveButton.onPressed, isNull);
    });

    testWidgets('weighs a new weight again when saved', (tester) async {
      await openSheet(tester, beans);

      await tester.enterText(field('130'), '260');
      await tester.pumpAndSettle();
      expect(find.textContaining('260 g · 260 kcal'), findsOneWidget);
      await save(tester);

      expect(savedBeans().rawText, '260 g black beans');
      expect(savedBeans().quantity, Quantity(260));
      expect(foods.matches.values.single.gramWeight, 260);
      expect(
        recipes.recipes[_F.recipeId]!.updatedAt,
        isNot(DateTime.utc(2026)),
      );
      expect(find.text('Save'), findsNothing);
    });

    testWidgets('saves an amount per serving for every serving', (
      tester,
    ) async {
      await openSheet(tester, beans);

      await tester.tap(find.text('Per serving'));
      await tester.pumpAndSettle();
      // The recipe makes 4 servings.
      expect(find.textContaining('520 g · 520 kcal'), findsOneWidget);
      await save(tester);

      expect(savedBeans().rawText, '130 g black beans per serving');
      expect(savedBeans().quantity, Quantity(520));
      expect(foods.matches.values.single.gramWeight, 520);

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(field('130'), findsOneWidget);
      await tester.enterText(field('black beans'), 'pinto beans');
      await save(tester);

      expect(savedBeans().rawText, '130 g pinto beans per serving');
      expect(savedBeans().quantity, Quantity(520));
    });

    testWidgets('asks what a can weighs, and remembers it for the food', (
      tester,
    ) async {
      await openSheet(tester, beans);

      await tester.enterText(field('130'), '1');
      await chooseUnit(tester, 'can');
      await tester.enterText(field('Preparation'), 'drained');
      await tester.pumpAndSettle();

      expect(find.text('How much does 1 can weigh?'), findsOneWidget);
      final saveButton = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Save'),
      );
      expect(saveButton.onPressed, isNull);

      await tester.enterText(field('How much does 1 can weigh?'), '15 oz');
      await tester.pump();
      await save(tester);

      expect(savedBeans().rawText, '1 can black beans, drained');
      expect(savedBeans().countWord, 'can');
      expect(savedBeans().preparation, 'drained');
      final grams = foods.matches.values.single.gramWeight;
      expect(grams, closeTo(425.2, 0.1));
      final can = foods.portions[blackBeans.id]!.single;
      expect(can.description, '1 can');
      expect(can.gramWeight, closeTo(425.2, 0.1));
    });

    testWidgets('keeps a weight the user gave when only the name changes', (
      tester,
    ) async {
      await openSheet(tester, beans);

      await tester.enterText(field('black beans'), 'Black beans');
      await tester.pump();
      await save(tester);

      expect(savedBeans().name, 'Black beans');
      expect(foods.matches.values.single.gramWeight, 130);
    });

    testWidgets('refuses an amount that is not a number or an empty name', (
      tester,
    ) async {
      await openSheet(tester, beans);

      await tester.enterText(field('130'), 'lots');
      await tester.pump();
      expect(find.text('Enter a number, such as 1 ½'), findsOneWidget);

      await tester.enterText(field('lots'), '');
      await tester.enterText(field('black beans'), ' ');
      await tester.pump();
      expect(find.text('Give the ingredient a name'), findsOneWidget);
      final saveButton = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Save'),
      );
      expect(saveButton.onPressed, isNull);
    });

    testWidgets('a line with no amount drops its unit', (tester) async {
      await openSheet(tester, beans);

      await tester.enterText(field('130'), '');
      await tester.pump();
      await save(tester);

      expect(savedBeans().rawText, 'black beans');
      expect(savedBeans().quantity, isNull);
      expect(savedBeans().unit, isNull);
      // An amount that can't be weighed leaves the line flagged.
      expect(foods.matches, isEmpty);
    });

    testWidgets('changes the food', (tester) async {
      await openSheet(tester, beans);

      await tester.tap(find.text('Change food'));
      await tester.pumpAndSettle();

      expect(find.text('Change match'), findsOneWidget);
    });

    testWidgets('searches every food for a line with no nutrition', (
      tester,
    ) async {
      await openSheet(tester, milk);

      await tester.tap(find.text('Search all foods'));
      await tester.pumpAndSettle();

      expect(find.text('Change match'), findsOneWidget);
      // No food yet, so no weight to correct until one is picked.
      expect(find.widgetWithText(TextField, 'Weight'), findsNothing);
    });

    testWidgets('matches the whole scanned package, as one carton', (
      tester,
    ) async {
      await openSheet(tester, milk);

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
      await tester.tap(find.widgetWithText(ChoiceChip, 'carton'));
      await tester.pump();
      expect(
        find.text('Changes the ingredient to 1 carton milk, 1000 g'),
        findsOneWidget,
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Use'));
      await tester.pumpAndSettle();

      expect(recipes.lines[milk]!.rawText, '1 carton milk');
      expect(recipes.lines[milk]!.countWord, 'carton');
      final match = foods.matches.values.singleWhere(
        (match) => match.ingredientLineId == milk,
      );
      expect(match.foodId, oatMilk.food.id);
      expect(match.gramWeight, 1000);
      expect(
        foods.portions[oatMilk.food.id]!.map((p) => p.description),
        contains('1 carton'),
      );
      // The sheet stays open on the new food, with the new amount.
      expect(field('1'), findsOneWidget);
      expect(find.text('Oat Milk'), findsOneWidget);
    });

    testWidgets('leaves the line as it was when the amount is cancelled', (
      tester,
    ) async {
      await openSheet(tester, milk);
      await tester.tap(find.text('Scan the package'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Camera'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Cancel').last);
      await tester.pumpAndSettle();

      expect(foods.matches.values.map((m) => m.ingredientLineId), [beans]);
    });
  });
}
