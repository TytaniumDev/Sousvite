import 'dart:typed_data';

import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/app/services/feedback_service.dart';
import 'package:sousvite/features/feedback/application/feedback_draft.dart';

import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';
import '../fakes.dart';

void main() {
  group(FeedbackDraft, () {
    late FakeFeedbackService service;
    late FakeRecipeRepository recipes;
    late ProviderContainer container;

    setUp(() {
      service = FakeFeedbackService();
      recipes = FakeRecipeRepository();
      container = ProviderContainer.test(
        overrides: [
          feedbackServiceProvider.overrideWithValue(service),
          recipeRepositoryProvider.overrideWithValue(recipes),
        ],
      );
    });

    FeedbackDraft draft() => container.read(feedbackDraftProvider.notifier);
    FeedbackReport state() => container.read(feedbackDraftProvider);
    final png = Uint8List.fromList([1, 2, 3]);

    test('starts empty', () {
      expect(state(), const FeedbackReport());
    });

    test('keeps the message and email', () {
      draft()
        ..updateMessage('Fix all matched nothing')
        ..updateEmail('cook@example.com');

      expect(state().message, 'Fix all matched nothing');
      expect(state().email, 'cook@example.com');
    });

    test('attaches and removes a screenshot with its location', () async {
      await draft().attachScreenshot(png, location: '/library');

      expect(state().screenshot, png);
      expect(state().location, '/library');
      expect(state().recipe, isNull);

      draft().removeScreenshot();

      expect(state().screenshot, isNull);
      expect(state().location, isNull);
    });

    test('attaches the whole recipe the screen shows, and removes it with '
        'the screenshot', () async {
      final recipe = RecipeFixtures.recipe(title: 'Vegan cookies');
      final line = RecipeFixtures.line('l1', name: 'sugar');
      final step = RecipeFixtures.step('s1', text: 'Cream the sugar.');
      recipes.seed(recipe: recipe, lines: [line], steps: [step]);

      await draft().attachScreenshot(
        png,
        location: '/cook/r1',
        recipeId: recipe.id,
      );

      expect(
        state().recipe,
        RecipeSnapshot(recipe: recipe, ingredientLines: [line], steps: [step]),
      );

      draft().removeScreenshot();

      expect(state().recipe, isNull);
    });

    test('attaches no recipe once it is deleted', () async {
      await draft().attachScreenshot(
        png,
        location: '/recipes/gone',
        recipeId: const RecipeId('gone'),
      );

      expect(state().screenshot, png);
      expect(state().recipe, isNull);
    });

    test('sends the trimmed report and starts a new one', () async {
      draft()
        ..updateMessage('  Fix all matched nothing \n')
        ..updateEmail(' cook@example.com ');
      await draft().attachScreenshot(png, location: '/library');

      await draft().send();

      expect(service.sent, [
        FeedbackReport(
          message: 'Fix all matched nothing',
          email: 'cook@example.com',
          screenshot: png,
          location: '/library',
        ),
      ]);
      expect(state(), const FeedbackReport());
    });

    test('keeps the draft when sending fails', () async {
      service.error = Exception('offline');
      draft().updateMessage('Fix all matched nothing');

      await expectLater(draft().send(), throwsException);

      expect(state().message, 'Fix all matched nothing');
    });
  });
}
