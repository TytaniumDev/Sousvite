import 'dart:convert';

import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sousvite/app/services/error_reporter.dart';
import 'package:sousvite/app/services/feedback_service.dart';

import '../../helpers/fakes/recipe_fixtures.dart';

class _MockHub() extends Mock implements Hub;

void main() {
  setUpAll(() => registerFallbackValue(SentryFeedback(message: '')));

  group(SentryFeedbackService, () {
    late _MockHub hub;

    setUp(() {
      hub = _MockHub();
      when(() => hub.captureFeedback(any(), hint: any(named: 'hint')))
          .thenAnswer((_) async => const SentryId.empty());
    });

    List<Object?> captured() => verify(
      () => hub.captureFeedback(captureAny(), hint: captureAny(named: 'hint')),
    ).captured;

    test('sends the message, email, location, and screenshot', () async {
      final png = Uint8List.fromList([1, 2, 3]);

      await SentryFeedbackService(hub).send(
        FeedbackReport(
          message: 'Fix all matched nothing',
          email: 'cook@example.com',
          screenshot: png,
          location: '/library/folders/f1',
        ),
      );

      final [feedback as SentryFeedback, hint as Hint] = captured();
      expect(feedback.message, 'Fix all matched nothing');
      expect(feedback.contactEmail, 'cook@example.com');
      expect(feedback.url, '/library/folders/f1');
      expect(hint.screenshot?.bytes, png);
      expect(hint.attachments, isEmpty);
    });

    test('attaches the recipe as JSON that reads back whole', () async {
      final recipe = RecipeSnapshot(
        recipe: RecipeFixtures.recipe(title: 'Vegan cookies'),
        ingredientLines: [
          RecipeFixtures.line(
            'l1',
            quantity: Quantity(1, 2),
            unit: Unit.cup,
            name: 'sugar',
          ),
        ],
        steps: [RecipeFixtures.step('s1', text: 'Cream the sugar.')],
      );

      await SentryFeedbackService(hub).send(
        FeedbackReport(
          message: 'The sugar amount is missing',
          location: '/cook/r1',
          recipe: recipe,
        ),
      );

      final [_, hint as Hint] = captured();
      final [attachment] = hint.attachments;
      expect(attachment.filename, 'recipe.json');
      expect(attachment.contentType, 'application/json');
      final json = utf8.decode(await attachment.bytes);
      expect(RecipeSnapshotJson.decode(json), recipe);
    });

    test('leaves out an empty email, the screenshot, and the recipe when '
        'there are none', () async {
      await SentryFeedbackService(hub)
          .send(const FeedbackReport(message: 'An idea'));

      final [feedback as SentryFeedback, hint as Hint] = captured();
      expect(feedback.contactEmail, isNull);
      expect(feedback.url, isNull);
      expect(hint.screenshot, isNull);
      expect(hint.attachments, isEmpty);
    });
  });

  group(DebugFeedbackService, () {
    test('prints the report', () async {
      final printed = <String?>[];
      final original = debugPrint;
      debugPrint = (message, {wrapWidth}) => printed.add(message);
      addTearDown(() => debugPrint = original);

      await const DebugFeedbackService().send(
        const FeedbackReport(message: 'An idea', location: '/settings'),
      );
      await const DebugFeedbackService().send(
        const FeedbackReport(message: 'Another'),
      );
      await const DebugFeedbackService().send(
        FeedbackReport(
          message: 'Sugar is missing',
          location: '/cook/r1',
          recipe: RecipeSnapshot(
            recipe: RecipeFixtures.recipe(title: 'Vegan cookies'),
          ),
        ),
      );

      expect(printed, [
        'Feedback: An idea (at /settings)',
        'Feedback: Another',
        'Feedback: Sugar is missing (at /cook/r1) with "Vegan cookies"',
      ]);
    });
  });

  group('feedbackServiceProvider', () {
    test('prints to the console when no DSN is set', () {
      final container = ProviderContainer.test(
        overrides: [sentryDsnProvider.overrideWithValue('')],
      );

      expect(
        container.read(feedbackServiceProvider),
        isA<DebugFeedbackService>(),
      );
    });

    test('uses Sentry when a DSN is set', () {
      final container = ProviderContainer.test(
        overrides: [
          sentryDsnProvider.overrideWithValue('https://key@sentry.invalid/1'),
        ],
      );

      expect(
        container.read(feedbackServiceProvider),
        isA<SentryFeedbackService>(),
      );
    });
  });
}
