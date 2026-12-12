import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/features/recipe/application/recipe_data.dart';
import 'package:sousvite/features/recipe/application/recipe_source.dart';

import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';

void main() {
  group('sourceOf', () {
    test('names the site from the import, with its link', () {
      expect(sourceOf('Serious Eats', 'https://www.seriouseats.com/chili'), (
        name: 'Serious Eats',
        link: Uri.parse('https://www.seriouseats.com/chili'),
      ));
    });

    test("names the link's site when the import found no name", () {
      expect(sourceOf(null, 'https://www.seriouseats.com/chili'), (
        name: 'seriouseats.com',
        link: Uri.parse('https://www.seriouseats.com/chili'),
      ));
      expect(sourceOf('  ', 'https://example.com'), (
        name: 'example.com',
        link: Uri.parse('https://example.com'),
      ));
    });

    test('has no link when the address is not a web link', () {
      expect(sourceOf('Grandma', null), (name: 'Grandma', link: null));
      expect(sourceOf('Grandma', 'the red book'), (
        name: 'Grandma',
        link: null,
      ));
    });

    test('is null when nothing names a source', () {
      expect(sourceOf(null, null), isNull);
      expect(sourceOf(null, 'not a link'), isNull);
    });
  });

  test("recipeSourceProvider reads the recipe's source", () async {
    final recipes = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe().copyWith(
          sourceUrl: 'https://example.com/pancakes',
        ),
      );
    final container = ProviderContainer.test(
      overrides: [recipeRepositoryProvider.overrideWithValue(recipes)],
    );
    final id = RecipeFixtures.recipe().id;
    container.listen(recipeSourceProvider(id), (_, _) {});
    expect(container.read(recipeSourceProvider(id)), isNull);

    await container.read(recipeProvider(id).future);

    expect(container.read(recipeSourceProvider(id)), (
      name: 'example.com',
      link: Uri.parse('https://example.com/pancakes'),
    ));
  });
}
