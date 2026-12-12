import 'package:domain/domain.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/app/services/link_service.dart';
import 'package:sousvite/features/recipe/presentation/recipe_menu.dart';
import 'package:sousvite/features/recipe/presentation/recipe_source_link.dart';

import '../../../helpers/fakes/fake_link_service.dart';
import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';
import '../../../helpers/helpers.dart';

void main() {
  const recipeId = RecipeId('r1');
  final link = Uri.parse('https://www.seriouseats.com/chili');
  late FakeRecipeRepository recipes;
  late FakeLinkService links;

  setUp(() {
    recipes = FakeRecipeRepository();
    links = FakeLinkService();
  });

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    String? sourceName,
    String? sourceUrl,
  }) async {
    recipes.seed(
      recipe: RecipeFixtures.recipe().copyWith(
        sourceName: sourceName,
        sourceUrl: sourceUrl,
      ),
    );
    await tester.pumpApp(
      Scaffold(body: Center(child: child)),
      overrides: [
        recipeRepositoryProvider.overrideWithValue(recipes),
        linkServiceProvider.overrideWithValue(links),
      ],
    );
    await tester.pumpAndSettle();
  }

  group(RecipeSourceLink, () {
    testWidgets('opens the original page', (tester) async {
      await pump(
        tester,
        const RecipeSourceLink(recipeId: recipeId),
        sourceName: 'Serious Eats',
        sourceUrl: link.toString(),
      );

      await tester.tap(find.text('From Serious Eats'));
      await tester.pumpAndSettle();

      expect(links.opened, [link]);
      expect(find.byType(SnackBar), findsNothing);
      expect(
        tester.getSemantics(find.text('From Serious Eats')),
        matchesSemantics(
          label: 'From Serious Eats',
          isLink: true,
          hasTapAction: true,
          hasFocusAction: true,
          isFocusable: true,
        ),
      );
      expect(tester.getSemantics(find.text('From Serious Eats')).linkUrl, link);
    });

    testWidgets("names the link's site when the import found no name", (
      tester,
    ) async {
      await pump(
        tester,
        const RecipeSourceLink(recipeId: recipeId),
        sourceUrl: link.toString(),
      );

      expect(find.text('From seriouseats.com'), findsOneWidget);
    });

    testWidgets('says so when the page does not open', (tester) async {
      links.canOpen = false;
      await pump(
        tester,
        const RecipeSourceLink(recipeId: recipeId),
        sourceUrl: link.toString(),
      );

      await tester.tap(find.text('From seriouseats.com'));
      await tester.pumpAndSettle();

      expect(find.text("Couldn't open the original recipe"), findsOneWidget);
    });

    testWidgets('is plain text without a link', (tester) async {
      await pump(
        tester,
        const RecipeSourceLink(recipeId: recipeId),
        sourceName: 'Grandma',
      );

      expect(find.text('From Grandma'), findsOneWidget);
      expect(find.byType(InkWell), findsNothing);
    });

    testWidgets('is hidden without a source', (tester) async {
      await pump(tester, const RecipeSourceLink(recipeId: recipeId));

      expect(find.textContaining('From'), findsNothing);
    });
  });

  group('RecipeMenu share original link', () {
    Future<void> openMenu(WidgetTester tester) async {
      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
    }

    testWidgets('shares the link with the recipe name', (tester) async {
      await pump(
        tester,
        const RecipeMenu(recipeId: recipeId),
        sourceUrl: link.toString(),
      );
      await openMenu(tester);

      await tester.tap(find.text('Share original link'));
      await tester.pumpAndSettle();

      final [shared] = links.shared;
      expect(shared.link, link);
      expect(shared.title, 'Oat pancakes');
      expect(shared.origin, tester.getRect(find.byType(RecipeMenu)));
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('copies the link when there is no share sheet', (tester) async {
      final clipboard = <Object?>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') clipboard.add(call.arguments);
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      links.canShare = false;
      await pump(
        tester,
        const RecipeMenu(recipeId: recipeId),
        sourceUrl: link.toString(),
      );
      await openMenu(tester);

      await tester.tap(find.text('Share original link'));
      await tester.pumpAndSettle();

      expect(clipboard, [
        {'text': link.toString()},
      ]);
      expect(find.text('Link copied'), findsOneWidget);
    });

    testWidgets('is left out without a link', (tester) async {
      await pump(
        tester,
        const RecipeMenu(recipeId: recipeId),
        sourceName: 'Grandma',
      );
      await openMenu(tester);

      expect(find.text('Share'), findsOneWidget);
      expect(find.text('Share original link'), findsNothing);
    });
  });
}
