import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/app/services/nutrition_api.dart';
import 'package:sousvite/features/editor/application/editor_draft.dart';
import 'package:sousvite/features/editor/application/editor_outline.dart';
import 'package:sousvite/features/editor/application/recipe_copies.dart';

import '../../../helpers/fakes/fake_folder_repository.dart';
import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';
import '../../nutrition/fakes.dart'
    show
        FakeFoodRepository,
        FakeUserRecipePrefsRepository,
        NutritionFixtures,
        emptyBundledFoods;

void main() {
  const recipeId = RecipeId('r1');
  const flour = IngredientLineId('flour');
  late FakeRecipeRepository recipes;
  late FakeFolderRepository folders;
  const soups = FolderId('soups');
  late ProviderContainer container;
  late FakeFoodRepository foods;

  setUp(() {
    recipes = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe(),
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
          RecipeFixtures.stepSection('serve', sortKey: 'c', name: 'Serve'),
        ],
        steps: [RecipeFixtures.step('mix', sectionId: 'prep')],
      );
    folders = FakeFolderRepository()
      ..seed(
        Folder(id: soups, name: 'Soups', createdAt: RecipeFixtures.createdAt),
      );
    foods = FakeFoodRepository();
    container = ProviderContainer.test(
      overrides: [
        recipeRepositoryProvider.overrideWithValue(recipes),
        folderRepositoryProvider.overrideWithValue(folders),
        foodRepositoryProvider.overrideWithValue(foods),
        userRecipePrefsRepositoryProvider.overrideWithValue(
          FakeUserRecipePrefsRepository(),
        ),
        emptyBundledFoods,
      ],
    );
  });

  /// Loads the draft for [id] and returns its notifier.
  Future<EditorDraft> load([RecipeId id = recipeId]) {
    container.listen(editorDraftProvider(id), (_, _) {});
    return container
        .read(editorDraftProvider(id).future)
        .then((_) => container.read(editorDraftProvider(id).notifier));
  }

  RecipeSnapshot draft([RecipeId id = recipeId]) =>
      container.read(editorDraftProvider(id)).requireValue.draft;

  bool hasChanges([RecipeId id = recipeId]) =>
      container.read(editorHasChangesProvider(id));

  test('loads a saved recipe without changes', () async {
    await load();
    expect(draft().ingredientLines, hasLength(3));
    expect(container.read(editorIsNewProvider(recipeId)), isFalse);
    expect(hasChanges(), isFalse);
  });

  test('starts a new recipe with a Prep section', () async {
    const id = RecipeId('new');
    final editor = await load(id);
    expect(container.read(editorIsNewProvider(id)), isTrue);
    expect(draft(id).stepSections.single.name, 'Prep');
    expect(hasChanges(id), isFalse);

    editor.setTitle('Soup');
    expect(hasChanges(id), isTrue);
  });

  test('edits the recipe fields', () async {
    final editor = await load()
      ..setTitle('Crepes')
      ..setServings(Quantity(2))
      ..setServings(Quantity.zero)
      ..setTotalTime(const Duration(minutes: 30))
      ..setNotes('Rest the batter.');
    expect(draft().recipe.title, 'Crepes');
    expect(draft().recipe.servings, Quantity(2));
    expect(draft().recipe.totalTime, const Duration(minutes: 30));
    expect(draft().recipe.notes, 'Rest the batter.');
    expect(hasChanges(), isTrue);
    editor.setTitle('Oat pancakes');
  });

  group('setSourceUrl', () {
    const imported = RecipeId('imported');

    setUp(
      () => recipes.seed(
        recipe: RecipeFixtures.recipe(id: imported.value).copyWith(
          sourceUrl: 'https://www.seriouseats.com/chili',
          sourceName: 'Serious Eats',
        ),
      ),
    );

    test('sets a typed link, adding https', () async {
      (await load()).setSourceUrl(' seriouseats.com/chili ');

      expect(draft().recipe.sourceUrl, 'https://seriouseats.com/chili');
      expect(draft().recipe.sourceName, isNull);
      expect(hasChanges(), isTrue);
    });

    test('keeps the import name while the link is on the same site', () async {
      (await load(imported)).setSourceUrl('https://www.seriouseats.com/soup');

      expect(
        draft(imported).recipe.sourceUrl,
        'https://www.seriouseats.com/soup',
      );
      expect(draft(imported).recipe.sourceName, 'Serious Eats');
    });

    test(
      'keeps the name when the link is typed again after clearing it',
      () async {
        (await load(imported))
          ..setSourceUrl('')
          ..setSourceUrl('https://www.seriouseats.com/chili');

        expect(hasChanges(imported), isFalse);
      },
    );

    test('drops the import name for a link on another site', () async {
      (await load(imported)).setSourceUrl('https://example.com/chili');

      expect(draft(imported).recipe.sourceUrl, 'https://example.com/chili');
      expect(draft(imported).recipe.sourceName, isNull);
    });

    test('removes the source when cleared', () async {
      (await load(imported)).setSourceUrl('  ');

      expect(draft(imported).recipe.sourceUrl, isNull);
      expect(draft(imported).recipe.sourceName, isNull);
    });

    test('ignores text that is not a link', () async {
      (await load(imported)).setSourceUrl('my notebook');

      expect(
        draft(imported).recipe.sourceUrl,
        'https://www.seriouseats.com/chili',
      );
      expect(hasChanges(imported), isFalse);
    });
  });

  test('adds pasted lines after a line, in order, parsed', () async {
    final editor = await load();
    final added = editor.addLines(['eggs', 'butter'], afterLineId: flour);
    expect(added, hasLength(2));

    final names = draft().ingredientLines
        .where((l) => l.sectionId == null)
        .map((l) => l.name);
    expect(names, ['flour', 'eggs', 'butter', 'milk']);

    editor.addLines(['pepper'], sectionId: const IngredientSectionId('sauce'));
    expect(
      container.read(
        editorLineIdsProvider(recipeId, const IngredientSectionId('sauce')),
      ),
      hasLength(2),
    );
  });

  test('sets a line through the parser and removes lines', () async {
    final editor = await load()
      ..setLineText(flour, '  rye flour ');
    final line = container.read(editorLineProvider(recipeId, flour));
    expect(line?.rawText, '  rye flour ');
    expect(line?.name, 'rye flour');

    editor.removeLine(flour);
    expect(container.read(editorLineProvider(recipeId, flour)), isNull);
  });

  test('splits a line into amount, unit, name, and preparation', () async {
    (await load()).setLineText(flour, '1 ½ cups rye flour, sifted');
    final line = container.read(editorLineProvider(recipeId, flour))!;
    expect(line.quantity, Quantity(3, 2));
    expect(line.unit, Unit.cup);
    expect(line.name, 'rye flour');
    expect(line.preparation, 'sifted');
  });

  test(
    'a pasted heading starts a new section for the lines after it',
    () async {
      final editor = await load();
      editor.addLines(['eggs', 'For the glaze:', 'sugar'], afterLineId: flour);

      final glaze = draft().ingredientSections.last;
      expect(glaze.name, 'Glaze');
      expect(
        container.read(editorLineIdsProvider(recipeId, null)),
        hasLength(3),
      );
      final glazeLines = draft().ingredientLines.where(
        (l) => l.sectionId == glaze.id,
      );
      expect(glazeLines.single.name, 'sugar');
    },
  );

  group('per serving', () {
    test('counts a line per serving for every serving', () async {
      final editor = await load()
        ..setServings(Quantity(2))
        ..setLineText(flour, '1/2 cup flour per serving');
      expect(
        container.read(editorLineProvider(recipeId, flour))?.quantity,
        Quantity.one,
      );
      expect(container.read(editorPerServingTotalProvider(recipeId, flour)), (
        quantity: Quantity.one,
        quantityMax: null,
        unit: Unit.cup,
        countWord: null,
        servings: Quantity(2),
      ));

      editor.setServings(Quantity(3));
      expect(
        container.read(editorLineProvider(recipeId, flour))?.quantity,
        Quantity(3, 2),
      );
      final added = editor.addLines(['1 egg each serving']).single;
      expect(
        container.read(editorLineProvider(recipeId, added))?.quantity,
        Quantity(3),
      );
    });

    test('switches a line to per serving and back', () async {
      final editor = await load()
        ..setServings(Quantity(2))
        ..setLineText(flour, '1 cup flour')
        ..toggleLinePerServing(flour);
      var line = container.read(editorLineProvider(recipeId, flour))!;
      expect(line.rawText, '1 cup flour per serving');
      expect(line.quantity, Quantity(2));
      expect(container.read(editorLinePerServingProvider(recipeId, flour)), (
        canToggle: true,
        perServing: true,
      ));

      editor
        ..toggleLinePerServing(flour)
        ..toggleLinePerServing(const IngredientLineId('gone'));
      line = container.read(editorLineProvider(recipeId, flour))!;
      expect(line.rawText, '1 cup flour');
      expect(line.quantity, Quantity.one);
    });

    test('leaves other lines alone', () async {
      await load()
        ..setLineText(flour, '1 cup flour')
        ..setServings(Quantity(3));
      expect(
        container.read(editorLineProvider(recipeId, flour))?.quantity,
        Quantity.one,
      );
      expect(
        container.read(editorPerServingTotalProvider(recipeId, flour)),
        isNull,
      );
    });
  });

  test('matches new and renamed lines to foods that clearly fit', () async {
    foods.addFood(NutritionFixtures.food('Avocados, raw'));
    final editor = await load()
      ..setLineText(flour, '100 g avocado');
    final added = editor.addLines(['50 g avocados']).single;
    final unnamed = editor.addLines(['100 g']).single;
    expect(await editor.save(), isTrue);

    final matched = {
      for (final match in foods.matches.values)
        match.ingredientLineId: match.gramWeight,
    };
    expect(matched, {flour: 100, added: 50});
    expect(matched, isNot(contains(unnamed)));
  });

  test('keeps a size in the name', () async {
    (await load()).setLineText(flour, '1 large egg');
    expect(
      container.read(editorLineProvider(recipeId, flour))?.name,
      'large egg',
    );
  });

  test('adds, renames, and removes ingredient sections', () async {
    final editor = await load();
    final id = editor.addIngredientSection('Topping')!;
    editor.renameIngredientSection(id, 'Glaze');
    expect(draft().ingredientSections.last.name, 'Glaze');

    editor.removeIngredientSection(const IngredientSectionId('sauce'));
    expect(container.read(editorIngredientSectionIdsProvider(recipeId)), [id]);
    expect(draft().ingredientLines.map((l) => l.name), ['flour', 'milk']);
  });

  test('edits steps and step sections', () async {
    final editor = await load();
    final stepId = editor.addStep(sectionId: const StepSectionId('cook'))!;
    editor.setStepText(stepId, 'Cook it.');
    expect(
      container.read(
        editorStepIdsProvider(recipeId, const StepSectionId('cook')),
      ),
      [stepId],
    );

    final sectionId = editor.addStepSection('Rest')!;
    editor.renameStepSection(sectionId, 'Chill');
    expect(draft().stepSections.last.name, 'Chill');

    editor
      ..removeStep(stepId)
      ..removeStepSection(const StepSectionId('prep'));
    expect(draft().steps, isEmpty);
  });

  test('moving a step section rekeys only that section', () async {
    final editor = await load()
      ..moveStepSection(2, 0);
    expect(container.read(editorStepSectionIdsProvider(recipeId)), const [
      StepSectionId('serve'),
      StepSectionId('prep'),
      StepSectionId('cook'),
    ]);
    expect(draft().stepSections[1].sortKey, const SortKey('a'));
    expect(draft().stepSections[2].sortKey, const SortKey('b'));

    editor
      ..moveStepSection(0, 2)
      ..moveStepSection(1, 1);
    expect(
      container.read(editorStepSectionIdsProvider(recipeId)).last,
      const StepSectionId('serve'),
    );
  });

  test('saves in one write, deleting what was removed', () async {
    final editor = await load()
      ..setTitle('  Crepes ')
      ..removeLine(flour)
      ..removeIngredientSection(const IngredientSectionId('sauce'))
      ..removeStepSection(const StepSectionId('prep'))
      ..addLines([' '])
      ..addStep();
    recipes.writes.clear();

    expect(await editor.save(), isTrue);
    expect(recipes.writes, [
      ('delete', flour),
      ('delete', const IngredientLineId('salt')),
      ('delete', const IngredientSectionId('sauce')),
      ('delete', const RecipeStepId('mix')),
      ('delete', const StepSectionId('prep')),
      isA<RecipeSnapshot>(),
    ]);
    expect(recipes.recipeById(recipeId)?.title, 'Crepes');
    expect(recipes.linesOf(recipeId).map((l) => l.name), ['milk']);
    expect(hasChanges(), isFalse);
  });

  test('does not save without a name', () async {
    final editor = await load(const RecipeId('new'));
    expect(await editor.save(), isFalse);
    expect(recipes.recipeById(const RecipeId('new')), isNull);
  });

  test('a new recipe saves without deleting anything', () async {
    const id = RecipeId('new');
    final editor = await load(id)
      ..setTitle('Soup');
    expect(await editor.save(), isTrue);
    expect(recipes.writes.last, isA<RecipeSnapshot>());
    expect(container.read(editorIsNewProvider(id)), isFalse);
  });

  test('saves a new recipe into the folder it was added from', () async {
    const id = RecipeId('new');
    final editor = await load(id);
    editor.setTitle('Soup');
    expect(await editor.save(folderId: soups), isTrue);
    expect(folders.recipeIdsIn(soups), [id]);
  });

  test('weighs a matched line again when its amount changes', () async {
    final editor = await load();
    foods.addFood(NutritionFixtures.food('flour'));
    for (final (line, grams) in [
      ('flour', 120.0),
      ('milk', 240.0),
      ('salt', 6.0),
    ]) {
      await foods.saveMatch(NutritionFixtures.match(line, line, grams));
    }

    editor
      ..setLineText(flour, '200 g flour')
      ..setLineText(const IngredientLineId('milk'), '1 can milk')
      ..setLineText(const IngredientLineId('salt'), 'sea salt');
    expect(await editor.save(), isTrue);

    final grams = {
      for (final match in foods.matches.values)
        match.ingredientLineId.value: match.gramWeight,
    };
    // Milk's can can't be weighed, so it is flagged instead of counted
    // at the old weight; salt kept its amount, so its weight stays.
    expect(grams, {'flour': 200, 'salt': 6});
  });

  group('scanned products', () {
    final butter = NutritionFixtures.packaged(
      'Creamy Peanut Butter',
      servingGrams: 32,
    );
    final milk = NutritionFixtures.packaged('Oat Milk');

    ScannedProduct scanned(OnlineFood food) =>
        (food: food, imageUrl: null, packageGrams: null);

    test('adds a line with one label serving, at the section end', () async {
      final editor = await load();

      final id = editor.addScannedProduct(
        scanned(butter),
        sectionId: const IngredientSectionId('sauce'),
      )!;

      final line = draft().ingredientLines.last;
      expect(line.id, id);
      expect(line.rawText, '32 g Creamy Peanut Butter');
      expect(line.quantity, Quantity(32));
      expect(line.unit, Unit.gram);
      expect(line.name, 'Creamy Peanut Butter');
      expect(line.sectionId, const IngredientSectionId('sauce'));
      expect(hasChanges(), isTrue);
    });

    test('matches each kept line to its food on save', () async {
      final editor = await load();
      final butterLine = editor.addScannedProduct(scanned(butter))!;
      final milkLine = editor.addScannedProduct(scanned(milk))!;
      final removed = editor.addScannedProduct(scanned(butter))!;
      editor
        ..setLineText(milkLine, '1 carton Oat Milk')
        ..removeLine(removed);

      expect(await editor.save(), isTrue);

      final match = foods.matches.values.single;
      expect(match.ingredientLineId, butterLine);
      expect(match.foodId, butter.food.id);
      expect(match.gramWeight, 32);
      // Oat milk's label has no serving to weigh a carton with, so the
      // line is left unmatched but the food is kept for fixing it.
      expect(foods.foods.keys, {butter.food.id, milk.food.id});
      expect(
        container
            .read(editorDraftProvider(recipeId))
            .requireValue
            .scannedProducts,
        isEmpty,
      );

      // Saving again doesn't match again.
      foods.matches.clear();
      expect(await editor.save(), isTrue);
      expect(foods.matches, isEmpty);
    });

    test('ties a product to a line, replacing its match on save', () async {
      final editor = await load();
      foods.matches[const NutritionMatchId('m-flour')] =
          NutritionFixtures.match('flour', 'usda:1', 120);
      expect(
        container.read(editorLineCanScanProvider(recipeId, flour)),
        isTrue,
      );

      editor
        ..setLineText(flour, '64 g flour')
        ..setScannedProduct(flour, scanned(butter));

      expect(draft().ingredientLines.first.rawText, '64 g flour');
      expect(
        container.read(editorLineCanScanProvider(recipeId, flour)),
        isFalse,
      );
      expect(await editor.save(), isTrue);
      final match = foods.matches.values.single;
      expect(match.id, const NutritionMatchId('m-flour'));
      expect(match.foodId, butter.food.id);
      expect(match.gramWeight, 64);
    });

    test('a scan alone is a change to save', () async {
      final editor = await load();
      editor.setScannedProduct(flour, scanned(butter));
      expect(hasChanges(), isTrue);
    });

    test('a blank line has nothing to scan for', () async {
      final editor = await load();
      editor.setLineText(flour, '');
      expect(
        container.read(editorLineCanScanProvider(recipeId, flour)),
        isFalse,
      );
    });

    test('adds nothing before the draft loads', () {
      final editor = container.read(editorDraftProvider(recipeId).notifier);
      expect(editor.addScannedProduct(scanned(butter)), isNull);
      editor.setScannedProduct(flour, scanned(butter));
    });
  });

  group(RecipeCopies, () {
    test('duplicates with new ids, then deletes and restores', () async {
      await folders.addRecipeToFolder(soups, recipeId);
      await load();
      final source = draft();
      final copies = container.read(recipeCopiesProvider);

      final copyId = await copies.duplicate(source, title: 'Copy');
      expect(copyId, isNot(recipeId));
      expect(recipes.recipeById(copyId)?.title, 'Copy');
      final lines = recipes.linesOf(copyId);
      expect(lines, hasLength(3));
      expect(lines.map((l) => l.id), isNot(contains(flour)));
      expect(lines.last.sectionId, isNot(const IngredientSectionId('sauce')));
      expect(recipes.stepsOf(copyId).single.sectionId, isNotNull);
      expect(folders.recipeIdsIn(soups), [recipeId, copyId]);

      await copies.delete(recipeId);
      expect(recipes.recipeById(recipeId), isNull);
      await copies.restore(source);
      expect(recipes.recipeById(recipeId), isNotNull);
    });
  });
}
