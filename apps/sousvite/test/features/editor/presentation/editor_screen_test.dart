import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/app/services/nutrition_api.dart';
import 'package:sousvite/features/editor/editor.dart';
import 'package:sousvite/features/editor/presentation/editor_screen.dart';
import 'package:sousvite/features/editor/presentation/ingredients_editor.dart';
import 'package:sousvite/features/editor/presentation/steps_editor.dart';
import 'package:sousvite/features/library/library.dart';
import 'package:sousvite/features/nutrition/nutrition.dart';
import 'package:sousvite/features/nutrition/presentation/barcode_camera.dart';
import 'package:sousvite/features/recipe/recipe.dart';

import '../../../helpers/fakes/fake_folder_repository.dart';
import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';
import '../../../helpers/helpers.dart';
import '../../nutrition/fakes.dart'
    show
        FakeFoodRepository,
        FakeNutritionApi,
        FakeUserRecipePrefsRepository,
        NutritionFixtures;

void main() {
  const recipeId = RecipeId('r1');
  const flour = IngredientLineId('flour');
  late FakeRecipeRepository recipes;
  final folders = FakeFolderRepository();
  late FakeFoodRepository foods;
  final butter = NutritionFixtures.packaged(
    'Creamy Peanut Butter',
    servingGrams: 32,
    brand: 'Jif',
    protein: 25,
    carbs: 25,
    fat: 50,
  );
  final oatMilk = NutritionFixtures.packaged('Oat Milk');

  /// The barcode the fake camera reads when tapped.
  var scanned = 'butter';

  setUp(() {
    foods = FakeFoodRepository();
    scanned = 'butter';
    recipes = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe().copyWith(sourceName: 'Grandma'),
        ingredientSections: [
          RecipeFixtures.ingredientSection('sauce', name: 'Sauce'),
        ],
        lines: [
          RecipeFixtures.line('flour', sortKey: 'a', name: 'flour'),
          RecipeFixtures.line('milk', sortKey: 'b', name: 'milk'),
          RecipeFixtures.line('salt', sectionId: 'sauce', name: 'salt'),
        ],
        stepSections: [
          RecipeFixtures.stepSection('prep', sortKey: 'a', name: 'Prep'),
          RecipeFixtures.stepSection('cook', sortKey: 'b', name: 'Cook'),
        ],
        steps: [RecipeFixtures.step('mix', sectionId: 'prep', text: 'Mix it.')],
      );
  });

  /// Opens the editor on top of a list screen, so Save and Back pop to it.
  Future<GoRouter> pumpEditor(
    WidgetTester tester, {
    RecipeId id = recipeId,
    String? location,
  }) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: LibraryRoutes.path,
      routes: [
        GoRoute(
          path: LibraryRoutes.path,
          builder: (_, _) => const Scaffold(body: Text('Library')),
        ),
        GoRoute(
          path: RecipeRoutes.path,
          builder: (_, state) => Text('Recipe ${state.pathParameters.values}'),
        ),
        ...EditorRoutes.routes,
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpRouterApp(
      router,
      overrides: [
        recipeRepositoryProvider.overrideWithValue(recipes),
        folderRepositoryProvider.overrideWithValue(folders),
        foodRepositoryProvider.overrideWithValue(foods),
        userRecipePrefsRepositoryProvider.overrideWithValue(
          FakeUserRecipePrefsRepository(),
        ),
        nutritionApiProvider.overrideWithValue(
          FakeNutritionApi(
            const [],
            barcodes: {'butter': butter, 'milk': oatMilk},
          ),
        ),
        barcodeCameraProvider.overrideWithValue(
          (onBarcode) => TextButton(
            onPressed: () => onBarcode(scanned),
            child: const Text('Camera'),
          ),
        ),
      ],
    );
    unawaited(router.push(location ?? EditorRoutes.location(id)));
    await tester.pumpAndSettle();
    return router;
  }

  Finder field(String label) => find.widgetWithText(TextField, label);

  Finder lineField(IngredientLineId id) => find.descendant(
    of: find.byKey(ValueKey(id)),
    matching: find.byType(TextField),
  );

  group(EditorScreen, () {
    testWidgets('shows the recipe and its import note', (tester) async {
      await pumpEditor(tester);

      expect(find.text('Edit recipe'), findsOneWidget);
      expect(find.textContaining('Imported from Grandma'), findsOneWidget);
      expect(find.byType(IngredientLineEditor), findsNWidgets(3));
      expect(find.byType(StepEditor), findsOneWidget);
      expect(find.text('Mix it.'), findsOneWidget);
    });

    testWidgets('saves edits and goes back', (tester) async {
      await pumpEditor(tester);

      await tester.enterText(field('Recipe name'), 'Crepes');
      await tester.enterText(field('Servings'), '2');
      await tester.enterText(field('Total time in minutes'), '30');
      await tester.enterText(field('Notes'), 'Rest the batter.');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Library'), findsOneWidget);
      final saved = recipes.recipeById(recipeId)!;
      expect(saved.title, 'Crepes');
      expect(saved.servings, Quantity(2));
      expect(saved.totalTime, const Duration(minutes: 30));
      expect(saved.notes, 'Rest the batter.');
    });

    testWidgets('saves a source link, and says when one is not a link', (
      tester,
    ) async {
      await pumpEditor(tester);
      expect(find.text('Enter a web address'), findsNothing);

      await tester.enterText(field('Source link'), 'my notebook');
      await tester.pump();
      expect(find.text('Enter a web address'), findsOneWidget);

      await tester.enterText(field('Source link'), 'example.com/pancakes');
      await tester.pump();
      expect(find.text('Enter a web address'), findsNothing);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final saved = recipes.recipeById(recipeId)!;
      expect(saved.sourceUrl, 'https://example.com/pancakes');
      // The name was for no link, so the link's site names it now.
      expect(saved.sourceName, isNull);
    });

    testWidgets("names an import's site from its link", (tester) async {
      recipes.seed(
        recipe: RecipeFixtures.recipe().copyWith(
          sourceUrl: 'https://www.seriouseats.com/chili',
        ),
      );
      await pumpEditor(tester);

      expect(
        find.textContaining('Imported from seriouseats.com'),
        findsOneWidget,
      );
      expect(
        find.widgetWithText(TextField, 'https://www.seriouseats.com/chili'),
        findsOneWidget,
      );
    });

    testWidgets('a new recipe needs a name, then opens the recipe', (
      tester,
    ) async {
      const id = RecipeId('new');
      final router = await pumpEditor(tester, id: id);
      expect(find.text('New recipe'), findsOneWidget);
      router.go(EditorRoutes.location(id));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save'));
      await tester.pump();
      expect(find.text('Give the recipe a name first'), findsOneWidget);

      await tester.enterText(field('Recipe name'), 'Soup');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Recipe (new)'), findsOneWidget);
      expect(recipes.recipeById(id)?.title, 'Soup');
    });

    testWidgets('saves a new recipe into the folder it was added from', (
      tester,
    ) async {
      const soups = FolderId('soups');
      final location = EditorRoutes.newRecipeLocation(folderId: soups);
      expect(Uri.parse(location).queryParameters, {'folder': 'soups'});
      expect(Uri.parse(EditorRoutes.newRecipeLocation()).hasQuery, isFalse);
      await pumpEditor(tester, location: location);

      await tester.enterText(field('Recipe name'), 'Soup');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(folders.recipeIdsIn(soups), hasLength(1));
    });

    testWidgets('typing in a line rebuilds only that line', (tester) async {
      await pumpEditor(tester);
      final builds = BuildCounter.start();

      await tester.enterText(lineField(flour), '2 cups rye flour');
      await tester.pump();

      expect(builds.of<IngredientLineEditor>(), 0);
      expect(builds.of<StepEditor>(), 0);
      expect(find.text('2 cups rye flour'), findsWidgets);
    });

    testWidgets('switches a line to per serving, and shows its total', (
      tester,
    ) async {
      await pumpEditor(tester);

      await tester.enterText(field('Servings'), '2');
      await tester.enterText(lineField(flour), '4 slices bread, toasted');
      await tester.pump();
      await tester.tap(find.byTooltip('Amount per serving').first);
      await tester.pump();

      expect(find.text('4 slices bread per serving, toasted'), findsOneWidget);
      expect(find.text('8\u00a0slices for 2 servings'), findsOneWidget);
      expect(find.byTooltip('Amount for the whole recipe'), findsOneWidget);

      await tester.enterText(field('Servings'), '1');
      await tester.pump();
      expect(find.text('4\u00a0slices for 1 serving'), findsOneWidget);

      await tester.tap(find.byTooltip('Amount for the whole recipe'));
      await tester.pump();
      expect(find.text('4 slices bread, toasted'), findsOneWidget);
      expect(find.textContaining('for 1 serving'), findsNothing);
    });

    testWidgets('a paste splits into lines and Enter adds one', (tester) async {
      await pumpEditor(tester);

      await tester.enterText(lineField(flour), 'flour\neggs\n\nbutter');
      await tester.pumpAndSettle();
      expect(find.byType(IngredientLineEditor), findsNWidgets(5));

      await tester.enterText(lineField(flour), 'flour\n');
      await tester.pumpAndSettle();
      expect(find.byType(IngredientLineEditor), findsNWidgets(6));
    });

    /// Scans a barcode under [section]'s lines, and adds it in the amount
    /// the dialog starts with unless [add] is false.
    Future<void> scanBarcode(
      WidgetTester tester, {
      int section = 0,
      bool add = true,
    }) async {
      await tester.tap(find.text('Scan barcode').at(section));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Camera'));
      await tester.pumpAndSettle();
      expect(find.text('How much did you use?'), findsOneWidget);
      if (!add) return;
      await tester.tap(find.widgetWithText(FilledButton, 'Add'));
      await tester.pumpAndSettle();
    }

    testWidgets('scans a barcode into a line, matched on save', (tester) async {
      await pumpEditor(tester);

      await scanBarcode(tester, section: 1);

      expect(find.byType(IngredientLineEditor), findsNWidgets(4));
      // Nothing is written until Save.
      expect(recipes.linesOf(recipeId), hasLength(3));
      expect(
        find.widgetWithText(TextField, '32 g Creamy Peanut Butter'),
        findsOneWidget,
      );

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final saved = recipes
          .linesOf(recipeId)
          .firstWhere((l) => l.rawText == '32 g Creamy Peanut Butter');
      expect(saved.sectionId, const IngredientSectionId('sauce'));
      final match = foods.matches.values.single;
      expect(match.ingredientLineId, saved.id);
      expect(match.gramWeight, 32);
    });

    testWidgets('shows what a scanned line was matched to', (tester) async {
      await pumpEditor(tester);

      await scanBarcode(tester, section: 1);

      final details = find.byType(ScannedFoodDetails);
      expect(details, findsOneWidget);
      Finder inDetails(Finder finder) =>
          find.descendant(of: details, matching: finder);
      expect(inDetails(find.text('Creamy Peanut Butter')), findsOneWidget);
      expect(inDetails(find.text('Jif')), findsOneWidget);
      expect(inDetails(find.text('Open Food Facts')), findsOneWidget);
      // 32 g of a food with 600 kcal, 25 g protein and carbs, and 50 g fat
      // in 100 g.
      expect(
        inDetails(find.text('192 kcal · 8 g protein · 8 g carbs · 16 g fat')),
        findsOneWidget,
      );

      // The nutrition follows the amount, and only this line rebuilds.
      final builds = BuildCounter.start();
      final line = find.widgetWithText(TextField, '32 g Creamy Peanut Butter');
      await tester.enterText(line, '64 g Creamy Peanut Butter');
      await tester.pump();
      expect(
        inDetails(find.text('384 kcal · 16 g protein · 16 g carbs · 32 g fat')),
        findsOneWidget,
      );
      expect(builds.of<ScannedFoodDetails>(), 1);
    });

    testWidgets('a line typed by hand shows no scanned details', (
      tester,
    ) async {
      await pumpEditor(tester);

      expect(find.byType(ScannedFoodDetails), findsNothing);
    });

    testWidgets('a scanned product without a serving asks for its amount', (
      tester,
    ) async {
      scanned = 'milk';
      await pumpEditor(tester);

      await scanBarcode(tester, add: false);

      final add = find.widgetWithText(FilledButton, 'Add');
      expect(tester.widget<FilledButton>(add).onPressed, isNull);
      await tester.enterText(find.widgetWithText(TextField, '200 g'), '250 g');
      await tester.pump();
      expect(find.text('Adds 250 g Oat Milk to the recipe'), findsOneWidget);
      await tester.tap(add);
      await tester.pumpAndSettle();

      expect(find.widgetWithText(TextField, '250 g Oat Milk'), findsOneWidget);
      expect(
        find.text('1500 kcal · 0 g protein · 0 g carbs · 0 g fat'),
        findsOneWidget,
      );
    });

    testWidgets('names a scanned line and counts its servings', (tester) async {
      await pumpEditor(tester);

      await scanBarcode(tester, add: false);
      await tester.enterText(
        find.widgetWithText(TextField, 'Creamy Peanut Butter'),
        'Peanut butter',
      );
      await tester.tap(find.byTooltip('More servings'));
      await tester.pump();
      expect(
        find.text('Adds 64 g Peanut butter to the recipe'),
        findsOneWidget,
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Add'));
      await tester.pumpAndSettle();

      expect(
        find.widgetWithText(TextField, '64 g Peanut butter'),
        findsOneWidget,
      );
    });

    testWidgets('scans the product used for a line, matched on save', (
      tester,
    ) async {
      await pumpEditor(tester);
      Finder scanFor(IngredientLineId id) => find.descendant(
        of: find.byKey(ValueKey(id)),
        matching: find.byTooltip('No nutrition. Scan the package'),
      );
      // No line has nutrition yet, so each says so.
      expect(
        find.byTooltip('No nutrition. Scan the package'),
        findsNWidgets(3),
      );

      await tester.enterText(lineField(flour), '64 g flour');
      await tester.tap(scanFor(flour));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Camera'));
      await tester.pumpAndSettle();
      expect(find.text('Counts 64 g in nutrition'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Use'));
      await tester.pumpAndSettle();

      // The line keeps its text, and shows the product instead.
      expect(find.widgetWithText(TextField, '64 g flour'), findsOneWidget);
      expect(find.byType(IngredientLineEditor), findsNWidgets(3));
      expect(scanFor(flour), findsNothing);
      expect(
        find.descendant(
          of: find.byType(ScannedFoodDetails),
          matching: find.text('Creamy Peanut Butter'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final match = foods.matches.values.single;
      expect(match.ingredientLineId, flour);
      expect(match.foodId, butter.food.id);
      expect(match.gramWeight, 64);
    });

    testWidgets('the whole package rewrites the line as one container', (
      tester,
    ) async {
      await pumpEditor(tester);

      await tester.tap(
        find.descendant(
          of: find.byKey(const ValueKey(flour)),
          matching: find.byTooltip('No nutrition. Scan the package'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Camera'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Whole package'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Package weight'),
        '16 oz',
      );
      await tester.tap(find.widgetWithText(ChoiceChip, 'jar'));
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Use'));
      await tester.pumpAndSettle();

      expect(find.widgetWithText(TextField, '1 jar flour'), findsOneWidget);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(foods.matches.values.single.gramWeight, closeTo(453.6, 0.1));
      expect(foods.portions[butter.food.id]!.first.description, '1 jar');
    });

    testWidgets('weighs a scanned line as the user says', (tester) async {
      await pumpEditor(tester);

      await tester.tap(
        find.descendant(
          of: find.byKey(const ValueKey(flour)),
          matching: find.byTooltip('No nutrition. Scan the package'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Camera'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Servings').last);
      await tester.pump();
      await tester.tap(find.byTooltip('More servings'));
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Use'));
      await tester.pumpAndSettle();
      expect(
        find.text('384 kcal · 16 g protein · 16 g carbs · 32 g fat'),
        findsOneWidget,
      );

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(foods.matches.values.single.gramWeight, 64);
    });

    testWidgets('a matched line offers scanning from an icon', (tester) async {
      await foods.saveMatch(
        NutritionMatch(
          id: const NutritionMatchId('m'),
          ingredientLineId: flour,
          foodId: butter.food.id,
          source: NutritionSource.openFoodFacts,
          gramWeight: 10,
        ),
      );
      await pumpEditor(tester);

      expect(
        find.byTooltip('No nutrition. Scan the package'),
        findsNWidgets(2),
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey(flour)),
          matching: find.byTooltip('Scan for nutrition'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('closing the scanner adds nothing', (tester) async {
      await pumpEditor(tester);

      await tester.tap(find.text('Scan barcode').first);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(CloseButton));
      await tester.pumpAndSettle();

      expect(find.byType(IngredientLineEditor), findsNWidgets(3));
    });

    testWidgets('adds and removes lines, sections, and steps', (tester) async {
      await pumpEditor(tester);

      await tester.tap(find.text('Add ingredient').first);
      await tester.pumpAndSettle();
      expect(find.byType(IngredientLineEditor), findsNWidgets(4));
      await tester.tap(find.byTooltip('Remove ingredient').first);
      await tester.pumpAndSettle();
      expect(find.byType(IngredientLineEditor), findsNWidgets(3));

      await tester.tap(find.text('Add section').first);
      await tester.pumpAndSettle();
      await tester.enterText(field('Section name').at(1), 'Glaze');
      await tester.tap(find.byTooltip('Remove section').first);
      await tester.pumpAndSettle();
      expect(find.text('Sauce'), findsNothing);

      await tester.tap(find.text('Add step').at(1));
      await tester.pumpAndSettle();
      expect(find.byType(StepEditor), findsNWidgets(2));
      await tester.enterText(
        find.descendant(
          of: find.byType(StepEditor).last,
          matching: find.byType(TextField),
        ),
        'Cook it.',
      );
      await tester.tap(find.byTooltip('Remove step').first);
      await tester.pumpAndSettle();
      expect(find.text('Mix it.'), findsNothing);

      await tester.tap(find.text('Add section').last);
      await tester.pumpAndSettle();
      await tester.enterText(field('Section name').last, 'Rest');
      await tester.tap(find.byTooltip('Remove section').last);
      await tester.pumpAndSettle();
      expect(find.text('Rest'), findsNothing);
    });

    testWidgets('dragging a step section reorders it', (tester) async {
      await pumpEditor(tester);

      final handle = find.byIcon(Symbols.drag_indicator_rounded).last;
      await tester.timedDrag(
        handle,
        const Offset(0, -300),
        const Duration(milliseconds: 500),
      );
      await tester.pumpAndSettle();

      final names = tester
          .widgetList<TextField>(field('Section name'))
          .map((f) => f.controller?.text);
      expect(names.skip(1), ['Cook', 'Prep']);
    });

    testWidgets('asks before discarding changes', (tester) async {
      await pumpEditor(tester);
      await tester.enterText(field('Recipe name'), 'Crepes');
      await tester.pump();

      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      await navigator.maybePop();
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);

      await tester.tap(find.text('Keep editing'));
      await tester.pumpAndSettle();
      expect(find.byType(EditorScreen), findsOneWidget);

      await navigator.maybePop();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.text('Library'), findsOneWidget);
      expect(recipes.recipeById(recipeId)?.title, 'Oat pancakes');
    });

    testWidgets('duplicates the recipe', (tester) async {
      await pumpEditor(tester);

      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Duplicate'));
      await tester.pumpAndSettle();

      expect(
        tester.widget<TextField>(field('Recipe name')).controller?.text,
        'Oat pancakes (copy)',
      );
    });

    testWidgets('deletes the recipe with Undo', (tester) async {
      await pumpEditor(tester);

      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete recipe'));
      await tester.pumpAndSettle();
      expect(find.text('Library'), findsOneWidget);
      expect(recipes.recipeById(recipeId), isNull);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(recipes.recipeById(recipeId), isNotNull);
    });

    testWidgets('a new recipe has no menu', (tester) async {
      await pumpEditor(tester, id: const RecipeId('new'));
      expect(find.byTooltip('More options'), findsNothing);
    });
  });
}
