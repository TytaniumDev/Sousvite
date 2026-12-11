import 'package:domain/domain.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/features/library/application/library_scope.dart';
import 'package:sousvite/features/library/library.dart';
import 'package:sousvite/features/library/presentation/folder_grid.dart';
import 'package:sousvite/features/library/presentation/folder_screen.dart';
import 'package:sousvite/features/library/presentation/folder_tile.dart';
import 'package:sousvite/features/library/presentation/library_recipe_card.dart';
import 'package:sousvite/features/library/presentation/library_screen.dart';
import 'package:sousvite/features/library/presentation/tile_flight.dart';
import 'package:sousvite/features/library/presentation/unsorted_recipe_tile.dart';
import 'package:sousvite/features/library/presentation/wiggle.dart';
import 'package:sousvite/features/recipe/recipe.dart';
import 'package:sousvite/shared/photos/photos.dart';
import 'package:sousvite/shared/photos/stored_photo_image.dart';

import '../../../helpers/fakes/fake_folder_repository.dart';
import '../../../helpers/fakes/fake_photo_store.dart';
import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';
import '../../../helpers/helpers.dart';

void main() {
  const breakfast = FolderId('breakfast');
  late FakeRecipeRepository recipes;
  late FakeFolderRepository folders;
  late FakePhotoStore photos;

  setUp(() {
    photos = FakePhotoStore();
    recipes = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe(id: 'oats').copyWith(
          totalTime: const Duration(minutes: 90),
          photoRef: 'oats-photo',
        ),
      )
      ..seed(
        recipe: RecipeFixtures.recipe(
          id: 'soup',
          title: 'Tomato soup',
          createdAt: DateTime.utc(2027),
        ),
      );
    folders = FakeFolderRepository()
      ..seed(
        Folder(
          id: breakfast,
          name: 'Breakfast',
          createdAt: RecipeFixtures.createdAt,
        ),
        [const RecipeId('oats')],
      );
  });

  List<Override> overrides() => [
    recipeRepositoryProvider.overrideWithValue(recipes),
    folderRepositoryProvider.overrideWithValue(folders),
    photoStoreProvider.overrideWithValue(photos),
  ];

  Future<void> pumpLibrary(WidgetTester tester) async {
    await tester.pumpApp(const LibraryScreen(), overrides: overrides());
    await tester.pumpAndSettle();
  }

  Iterable<FolderTile> tiles(WidgetTester tester) =>
      tester.widgetList<FolderTile>(find.byType(FolderTile));

  group(LibraryScreen, () {
    testWidgets('shows recipes in no folder, each folder, then new', (
      tester,
    ) async {
      await pumpLibrary(tester);

      expect(tiles(tester).map((tile) => tile.title), [
        'Tomato soup',
        'Breakfast',
        'New folder',
      ]);
      expect(find.byType(LibraryRecipeCard), findsNothing);
      final breakfastTile = tiles(tester).elementAt(1);
      expect(breakfastTile.subtitle, '1 recipe');
      expect(
        breakfastTile.images.single,
        isA<ResizeImage>().having(
          (image) => image.imageProvider,
          'photo',
          StoredPhotoImage(photos, 'oats-photo'),
        ),
      );
      final soupTile = tiles(tester).first;
      expect(soupTile.subtitle, 'No folder');
      expect(soupTile.images, isEmpty);
    });

    testWidgets('shows only folders once every recipe is filed', (
      tester,
    ) async {
      await folders.addRecipeToFolder(breakfast, const RecipeId('soup'));
      await pumpLibrary(tester);

      expect(tiles(tester).map((tile) => tile.title), [
        'Breakfast',
        'New folder',
      ]);
      expect(tiles(tester).first.subtitle, '2 recipes');
    });

    testWidgets('renaming a folder rebuilds only its tile', (tester) async {
      final builds = BuildCounter.start();
      await pumpLibrary(tester);
      builds.reset();

      await folders.saveFolder(
        Folder(
          id: breakfast,
          name: 'Mornings',
          createdAt: RecipeFixtures.createdAt,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Mornings'), findsOneWidget);
      expect(
        builds.ofKey(const ValueKey<LibraryScope>(FolderRecipes(breakfast))),
        1,
      );
      expect(builds.ofKey(const ValueKey(RecipeId('soup'))), 0);
      expect(builds.of<FolderGrid>(), 0);
    });

    testWidgets('searching swaps the tiles for matching recipes', (
      tester,
    ) async {
      await pumpLibrary(tester);

      await tester.enterText(find.byType(SearchBar), 'tomato');
      await tester.pumpAndSettle();
      expect(find.byType(FolderTile), findsNothing);
      expect(find.byType(LibraryRecipeCard), findsOneWidget);
      expect(find.text('Tomato soup'), findsOneWidget);

      await tester.enterText(find.byType(SearchBar), 'waffles');
      await tester.pumpAndSettle();
      expect(find.text('No matching recipes'), findsOneWidget);

      await tester.enterText(find.byType(SearchBar), ' ');
      await tester.pumpAndSettle();
      expect(find.byType(FolderTile), findsNWidgets(3));
    });

    testWidgets('shows three tiles across a phone', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await pumpLibrary(tester);

      final tops = [
        for (final element in find.byType(FolderTile).evaluate())
          tester.getTopLeft(find.byWidget(element.widget)).dy,
      ];
      expect(tops, hasLength(3));
      expect(tops.toSet(), hasLength(1));
    });

    testWidgets('tiles touch, and their photos line up with the search', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await pumpLibrary(tester);

      final inks = [
        for (final element in find.byType(FolderTile).evaluate())
          tester.getRect(
            find.descendant(
              of: find.byWidget(element.widget),
              matching: find.byType(InkWell),
            ),
          ),
      ];
      expect(inks[1].left, inks[0].right);
      expect(inks[2].left, inks[1].right);
      final firstPhoto = tester.getRect(find.byType(AspectRatio).first);
      expect(firstPhoto.left, tester.getRect(find.byType(SearchBar)).left);
    });

    testWidgets('a folder tile opens its folder, a recipe tile its recipe', (
      tester,
    ) async {
      final router = GoRouter(
        initialLocation: LibraryRoutes.path,
        routes: [
          ...LibraryRoutes.routes,
          GoRoute(
            path: RecipeRoutes.path,
            builder: (_, state) =>
                Text('Recipe ${state.pathParameters['recipeId']}'),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpRouterApp(router, overrides: overrides());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Breakfast'));
      await tester.pumpAndSettle();
      expect(find.byType(FolderScreen), findsOneWidget);
      expect(find.text('Oat pancakes'), findsOneWidget);
      expect(find.text('Tomato soup'), findsNothing);

      router.pop();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Tomato soup'));
      await tester.pumpAndSettle();
      expect(find.text('Recipe soup'), findsOneWidget);
    });

    testWidgets('creates a folder from the new folder tile', (tester) async {
      await pumpLibrary(tester);

      await tester.tap(find.text('New folder'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'Soups');
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();

      expect(find.text('Soups'), findsOneWidget);
      expect(folders.allFolders, hasLength(2));
    });

    testWidgets('cancelling the folder dialog creates nothing', (tester) async {
      await pumpLibrary(tester);

      await tester.tap(find.text('New folder'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(folders.allFolders, hasLength(1));
    });
  });

  group('arranging', () {
    /// Lets flights land and springs settle while tiles keep wiggling,
    /// which pumpAndSettle would wait on forever.
    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    /// Presses and holds the soup's tile until it lifts.
    Future<TestGesture> pickUpSoup(WidgetTester tester) async {
      final gesture = await tester.startGesture(
        tester.getCenter(find.text('Tomato soup')),
      );
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      await tester.pump();
      return gesture;
    }

    Future<void> dragSoupTo(WidgetTester tester, Finder target) async {
      final gesture = await pickUpSoup(tester);
      // Two moves: the first leaves the tile, the second enters the target.
      await gesture.moveBy(const Offset(0, 20));
      await tester.pump();
      await gesture.moveTo(tester.getCenter(target));
      await tester.pump();
      await gesture.up();
      await settle(tester);
    }

    bool soupHidden(WidgetTester tester) => !tester
        .widget<Visibility>(
          find.ancestor(
            of: find.byType(Wiggle).first,
            matching: find.byType(Visibility),
          ),
        )
        .visible;

    testWidgets('holding a recipe lifts it and starts arranging', (
      tester,
    ) async {
      await pumpLibrary(tester);
      expect(find.text('Done'), findsNothing);

      final gesture = await pickUpSoup(tester);

      expect(find.text('Done'), findsOneWidget);
      expect(find.byType(LiftIn), findsOneWidget);
      expect(soupHidden(tester), isTrue);
      await gesture.up();
      await settle(tester);
    });

    testWidgets('dropping a recipe on a folder files it there', (tester) async {
      await pumpLibrary(tester);

      await dragSoupTo(tester, find.text('Breakfast'));
      await tester.pumpAndSettle();

      expect(folders.recipeIdsIn(breakfast), contains(const RecipeId('soup')));
      expect(find.byType(UnsortedRecipeTile), findsNothing);
      expect(tiles(tester).first.subtitle, '2 recipes');
      // Nothing is left to file, so arranging stops.
      expect(find.text('Done'), findsNothing);
    });

    testWidgets('dropping a recipe elsewhere flies it back', (tester) async {
      await pumpLibrary(tester);

      await dragSoupTo(tester, find.byType(SearchBar));

      expect(folders.recipeIdsIn(breakfast), isNot(contains('soup')));
      expect(soupHidden(tester), isFalse);
      expect(find.text('Done'), findsOneWidget);

      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();
      expect(find.text('Done'), findsNothing);
    });

    testWidgets('dropping a recipe on New folder files it in a new one', (
      tester,
    ) async {
      await pumpLibrary(tester);

      await dragSoupTo(tester, find.text('New folder'));
      await tester.enterText(find.byType(TextField).last, 'Soups');
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();

      final soups = folders.allFolders.singleWhere((f) => f.name == 'Soups');
      expect(folders.recipeIdsIn(soups.id), [const RecipeId('soup')]);
      expect(find.byType(UnsortedRecipeTile), findsNothing);
    });

    testWidgets('cancelling the new folder puts the recipe back', (
      tester,
    ) async {
      await pumpLibrary(tester);

      await dragSoupTo(tester, find.text('New folder'));
      await tester.tap(find.text('Cancel'));
      await settle(tester);

      expect(folders.allFolders, hasLength(1));
      expect(find.byType(UnsortedRecipeTile), findsOneWidget);
      expect(soupHidden(tester), isFalse);
    });

    testWidgets('while arranging, a tap or Back stops it instead', (
      tester,
    ) async {
      await pumpLibrary(tester);

      Future<void> startArranging() async {
        final gesture = await pickUpSoup(tester);
        await gesture.up();
        await settle(tester);
        expect(find.text('Done'), findsOneWidget);
      }

      for (final tile in ['Breakfast', 'New folder', 'Tomato soup']) {
        await startArranging();
        await tester.tap(find.text(tile));
        await settle(tester);
        expect(find.text('Done'), findsNothing, reason: tile);
        expect(find.byType(FolderScreen), findsNothing);
        expect(find.byType(AlertDialog), findsNothing);
      }

      await startArranging();
      await tester.binding.handlePopRoute();
      await settle(tester);
      expect(find.text('Done'), findsNothing);
    });

    testWidgets('a screen reader moves a recipe with the folders sheet', (
      tester,
    ) async {
      await pumpLibrary(tester);

      final semantics = tester.widget<Semantics>(
        find
            .ancestor(
              of: find.byType(LongPressDraggable<DraggedRecipe>),
              matching: find.byType(Semantics),
            )
            .first,
      );
      semantics.properties.customSemanticsActions!.values.single();
      await tester.pumpAndSettle();

      expect(find.text('Folders'), findsOneWidget);
    });
  });
}
