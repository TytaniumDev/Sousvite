import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/providers/repositories.dart';
import 'package:sousvite/features/cooking/application/screen_awake.dart';
import 'package:sousvite/features/cooking/application/timer_alarm.dart';
import 'package:sousvite/features/cooking/presentation/cooking_page.dart';
import 'package:sousvite/features/cooking/presentation/cooking_screen.dart';
import 'package:sousvite/features/cooking/presentation/cooking_step_page.dart';
import 'package:sousvite/features/cooking/presentation/step_pills.dart';
import 'package:sousvite/features/cooking/presentation/timer_alert.dart';
import 'package:sousvite/features/cooking/presentation/timer_tray.dart';
import 'package:sousvite/features/recipe/recipe.dart';

import '../../../helpers/fakes/fake_recipe_repository.dart';
import '../../../helpers/fakes/fake_user_recipe_prefs_repository.dart';
import '../../../helpers/fakes/recipe_fixtures.dart';
import '../../../helpers/helpers.dart';
import '../../settings/fakes.dart'
    show FakeAppSettingsRepository, FakeMeasuringToolRepository;
import '../fake_screen_awake.dart';
import '../fake_timer_alarm.dart';

void main() {
  const recipeId = RecipeId('r1');
  late FakeRecipeRepository recipes;
  late FakeScreenAwake screen;

  final flour = RecipeFixtures.line(
    'flour',
    quantity: Quantity(3, 4),
    unit: Unit.cup,
    name: 'flour',
  );
  final milk = RecipeFixtures.line(
    'milk',
    quantity: Quantity.one,
    unit: Unit.cup,
    name: 'milk',
  );
  final sugar = RecipeFixtures.line(
    'sugar',
    quantity: Quantity(5),
    unit: Unit.teaspoon,
    name: 'sugar',
  );

  late FakeAppSettingsRepository settings;
  late FakeTimerAlarm alarm;

  setUp(() {
    alarm = FakeTimerAlarm();
    settings = FakeAppSettingsRepository();
    screen = FakeScreenAwake();
    recipes = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe(),
        lines: [flour, milk, sugar],
        stepSections: [RecipeFixtures.stepSection('bake', name: 'Bake')],
        steps: [
          RecipeFixtures.step('mix', text: 'Whisk the flour, sugar, and milk.'),
          RecipeFixtures.step(
            'oven',
            sectionId: 'bake',
            text: 'Bake for 20 minutes.',
          ),
        ],
      );
  });

  List<Override> overrides() => [
    recipeRepositoryProvider.overrideWithValue(recipes),
    userRecipePrefsRepositoryProvider.overrideWithValue(
      FakeUserRecipePrefsRepository(),
    ),
    screenAwakeProvider.overrideWithValue(screen),
    measuringToolRepositoryProvider.overrideWithValue(
      FakeMeasuringToolRepository(),
    ),
    appSettingsRepositoryProvider.overrideWithValue(settings),
    timerAlarmProvider.overrideWithValue(alarm),
  ];

  Future<void> pumpCooking(WidgetTester tester) async {
    await tester.pumpApp(
      const CookingScreen(recipeId: recipeId),
      overrides: overrides(),
    );
    await tester.pumpAndSettle();
  }

  /// Opens the step's ingredients, which start collapsed.
  Future<void> openIngredients(WidgetTester tester) async {
    await tester.tap(find.text('Ingredients for this step'));
    await tester.pumpAndSettle();
  }

  testWidgets('shows one step in the cooking theme, screen on', (tester) async {
    await pumpCooking(tester);

    expect(find.bySemanticsLabel('Step 1 of 2'), findsOneWidget);
    expect(find.textContaining('Whisk', findRichText: true), findsOneWidget);
    expect(find.text('Bake for 20 minutes.'), findsNothing);
    final theme = Theme.of(tester.element(find.byType(CookingStepText)));
    expect(theme.colorScheme, AppColorSchemes.cookingLight);
    expect(screen.isOn, isTrue);

    await tester.pumpWidget(const SizedBox());
    expect(screen.isOn, isFalse);
  });

  testWidgets('places amounts in the step, scaled, with measuring guides', (
    tester,
  ) async {
    await pumpCooking(tester);
    await openIngredients(tester);

    expect(
      find.text(
        'Whisk ¾\u00a0cup flour, 5\u00a0tsp sugar, and 1\u00a0cup milk.',
        findRichText: true,
      ),
      findsOneWidget,
    );
    // ¾ cup is one of your cups, so only the sugar's row has a guide.
    expect(find.byType(MeasuringGuide), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(ValueKey(sugar.id)),
        matching: find.byType(MeasuringGuide),
      ),
      findsOneWidget,
    );
    expect(find.text('Use'), findsOneWidget);
    expect(find.text('1\u00a0Tbsp'), findsOneWidget);
    expect(find.text('1\u00a0tsp'), findsNWidgets(2));

    ProviderScope.containerOf(tester.element(find.byType(CookingScreen)))
        .read(recipeScaleProvider(recipeId).notifier)
        .scaleBy(Quantity(2));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Whisk 1 ½\u00a0cups flour', findRichText: true),
      findsOneWidget,
    );
  });

  testWidgets('shows a count word with the amount, scaled', (tester) async {
    recipes = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe(),
        lines: [
          RecipeFixtures.line(
            'garlic',
            quantity: Quantity(3),
            countWord: 'clove',
            name: 'garlic',
          ),
        ],
        steps: [RecipeFixtures.step('fry', text: 'Add the garlic.')],
      );
    await pumpCooking(tester);
    expect(
      find.text('Add 3\u00a0cloves garlic.', findRichText: true),
      findsOneWidget,
    );

    ProviderScope.containerOf(tester.element(find.byType(CookingScreen)))
        .read(recipeScaleProvider(recipeId).notifier)
        .scaleBy(Quantity(2));
    await tester.pumpAndSettle();
    expect(
      find.text('Add 6\u00a0cloves garlic.', findRichText: true),
      findsOneWidget,
    );
  });

  testWidgets('tapping garlic cloves shows jarred garlic, not checked', (
    tester,
  ) async {
    recipes = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe(),
        lines: [
          RecipeFixtures.line(
            'garlic',
            quantity: Quantity(3),
            countWord: 'clove',
            name: 'garlic',
          ),
        ],
        steps: [RecipeFixtures.step('fry', text: 'Add the garlic.')],
      );
    await pumpCooking(tester);
    await openIngredients(tester);

    await tester.tap(find.byType(AmountText));
    await tester.pumpAndSettle();

    expect(find.text('1 ½\u00a0tsp'), findsOneWidget);
    expect(
      find.text('Add 1 ½\u00a0tsp garlic.', findRichText: true),
      findsOneWidget,
    );
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isFalse);
    expect(settings.current.jarredGarlic, isTrue);
  });

  testWidgets('moves with Next and Back, and by swiping', (tester) async {
    final builds = BuildCounter.start();
    await pumpCooking(tester);
    expect(find.text('Back'), findsOneWidget);
    builds.reset();

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Bake · Step 2 of 2'), findsOneWidget);
    expect(find.text('Bake for 20 minutes.'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
    expect(builds.of<CookingScreen>(), 0);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Step 1 of 2'), findsOneWidget);

    await tester.fling(
      find.byType(CookingStepPage),
      const Offset(-400, 0),
      1000,
    );
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Bake · Step 2 of 2'), findsOneWidget);
  });

  testWidgets('checks off this step’s ingredients, one row at a time', (
    tester,
  ) async {
    final builds = BuildCounter.start();
    await pumpCooking(tester);

    // The list starts collapsed, so the step gets the screen.
    expect(find.text('Ingredients for this step'), findsOneWidget);
    expect(find.text('3 ingredients'), findsOneWidget);
    expect(find.text('¾ cup'), findsNothing);
    await openIngredients(tester);
    expect(find.text('¾ cup'), findsOneWidget);
    builds.reset();

    await tester.tap(find.text('milk'));
    await tester.pumpAndSettle();

    final checkbox = tester.widget<Checkbox>(
      find.descendant(
        of: find.byKey(ValueKey(milk.id)),
        matching: find.byType(Checkbox),
      ),
    );
    expect(checkbox.value, isTrue);
    expect(builds.ofKey(ValueKey(milk.id)), 1);
    expect(builds.ofKey(ValueKey(flour.id)), 0);
    expect(builds.of<CookingStepText>(), 0);
  });

  testWidgets('starts a timer that stays in the tray on every step', (
    tester,
  ) async {
    await pumpCooking(tester);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Start a timer for 20 minutes'));
    await tester.pump(const Duration(seconds: 1));
    final tray = find.descendant(
      of: find.byType(TimerTray),
      matching: find.byType(TimerButton),
    );
    expect(tray, findsOneWidget);
    // The tray says which step and sentence the timer is for.
    expect(
      find.descendant(
        of: tray,
        matching: find.text('Step 2 · Bake for 20 minutes.'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Back'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(TimerButton), findsOneWidget);

    await tester.tap(find.byType(TimerButton));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(TimerButton), findsNothing);
  });

  testWidgets('a done timer takes over the screen and rings until stopped', (
    tester,
  ) async {
    await pumpCooking(tester);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start a timer for 20 minutes'));
    await tester.pump();
    // Leave the step: the alert shows wherever you are.
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.byType(TimerAlert), findsOneWidget);
    expect(find.text('Stop'), findsNothing);

    await tester.pump(const Duration(minutes: 20));
    await tester.pump();
    expect(alarm.isRinging, isTrue);
    expect(find.text('Stop'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(TimerAlert),
        matching: find.text('Step 2 · Bake for 20 minutes.'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Stop'));
    await tester.pump();
    expect(alarm.isRinging, isFalse);
    expect(find.text('Stop'), findsNothing);
    expect(find.byType(TimerButton), findsNothing);
  });

  testWidgets('the alert holds still when motion is reduced', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await pumpCooking(tester);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start a timer for 20 minutes'));
    await tester.pump(const Duration(minutes: 20));
    await tester.pump();
    expect(
      find.descendant(
        of: find.byType(TimerAlert),
        matching: find.byType(RotationTransition),
      ),
      findsNothing,
    );
    await tester.tap(find.text('Stop'));
    await tester.pump();
  });

  testWidgets('a timer button fills the step and tells timers apart', (
    tester,
  ) async {
    recipes = FakeRecipeRepository()
      ..seed(
        recipe: RecipeFixtures.recipe(),
        steps: [
          RecipeFixtures.step(
            'simmer',
            text: 'Simmer for 2 minutes. Add the garlic and cook 30 seconds.',
          ),
        ],
      );
    await pumpCooking(tester);

    expect(find.text('Simmer for 2 minutes.'), findsOneWidget);
    expect(find.text('Add the garlic and cook 30 seconds.'), findsOneWidget);
    final button = find.ancestor(
      of: find.text('Start a timer for 2 minutes'),
      matching: find.byType(TimerButton),
    );
    final page = tester.getSize(find.byType(CookingStepPage));
    final size = tester.getSize(button);
    expect(size.width, greaterThan(page.width / 2));
    expect(size.height, greaterThanOrEqualTo(48));
  });

  testWidgets('the step pills fill the app bar after Close', (tester) async {
    await pumpCooking(tester);

    final pills = find.descendant(
      of: find.byType(AppBar),
      matching: find.byType(StepPills),
    );
    expect(pills, findsOneWidget);
    final close = tester.getRect(find.byType(CloseCookingButton));
    final bar = tester.getRect(find.byType(AppBar));
    final rect = tester.getRect(pills);
    expect(rect.left, greaterThan(close.right));
    expect(rect.width, greaterThan(bar.width * 0.8));
  });

  testWidgets('the step pills follow a swipe', (tester) async {
    await pumpCooking(tester);
    expect(find.byType(StepPills), findsOneWidget);

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(PageView)),
    );
    await gesture.moveBy(const Offset(-100, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(-500, 0));
    await tester.pump();
    expect(find.byType(StepPills), findsOneWidget);
    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Bake · Step 2 of 2'), findsOneWidget);
  });

  testWidgets('says when there are no steps', (tester) async {
    recipes = FakeRecipeRepository()..seed(recipe: RecipeFixtures.recipe());
    await pumpCooking(tester);
    expect(find.text('No steps yet'), findsOneWidget);
    expect(find.byType(CloseCookingButton), findsOneWidget);
    expect(find.byType(StepPills), findsNothing);
  });

  testWidgets('lists the ingredients above the step on a phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpCooking(tester);

    // The ingredients come first, so you can get them ready.
    expect(
      tester.getTopLeft(find.text('Ingredients for this step')).dy,
      lessThan(
        tester.getTopLeft(find.textContaining('Whisk', findRichText: true)).dy,
      ),
    );
  });

  testWidgets('shows ingredients beside the step on a wide window', (
    tester,
  ) async {
    tester.setWindowWidth(PaneLayout.twoPaneMinWidth);
    await pumpCooking(tester);

    final step = tester.getTopLeft(
      find.textContaining('Whisk', findRichText: true),
    );
    final ingredients = tester.getTopLeft(
      find.text('Ingredients for this step'),
    );
    expect(ingredients.dx, greaterThan(step.dx));
  });

  testWidgetsAtEverySize('lays out a step', (tester, sizeClass) async {
    await pumpCooking(tester);

    final step = tester.getTopLeft(
      find.textContaining('Whisk', findRichText: true),
    );
    final ingredients = tester.getTopLeft(
      find.text('Ingredients for this step'),
    );
    if (sizeClass.isAtLeast(.expanded)) {
      expect(ingredients.dx, greaterThan(step.dx));
    } else {
      expect(ingredients.dy, lessThan(step.dy));
    }
  });

  testWidgets('keeps Back and Next to the reading column on a wide window', (
    tester,
  ) async {
    tester.setWindowWidth(1600);
    await pumpCooking(tester);

    tester
      ..expectInCenteredColumn(
        find.byType(FilledButton),
        ReadingColumn.readingWidth,
      )
      ..expectInCenteredColumn(
        find.byType(OutlinedButton),
        ReadingColumn.readingWidth,
      );
  });

  group('leaving', () {
    late List<String> visited;

    Future<GoRouter> pumpWithRouter(
      WidgetTester tester, {
      String initialLocation = '/recipes/r1',
    }) async {
      visited = [];
      final router = GoRouter(
        initialLocation: initialLocation,
        routes: [
          GoRoute(
            path: '/recipes/r1',
            builder: (_, _) {
              visited.add('recipe');
              return const SizedBox();
            },
            routes: [
              GoRoute(
                path: 'cook',
                builder: (_, _) => const CookingScreen(recipeId: recipeId),
              ),
            ],
          ),
          GoRoute(
            path: '/cook',
            builder: (_, _) => const CookingScreen(recipeId: recipeId),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpRouterApp(router, overrides: overrides());
      await tester.pumpAndSettle();
      return router;
    }

    testWidgets('closing keeps your place', (tester) async {
      final router = await pumpWithRouter(tester);
      unawaited(router.push('/recipes/r1/cook'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Close cooking mode'));
      await tester.pumpAndSettle();
      expect(find.byType(CookingScreen), findsNothing);

      unawaited(router.push('/recipes/r1/cook'));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Bake · Step 2 of 2'), findsOneWidget);
    });

    testWidgets('done starts over next time', (tester) async {
      final router = await pumpWithRouter(tester);
      unawaited(router.push('/recipes/r1/cook'));
      await tester.pumpAndSettle();
      await openIngredients(tester);
      await tester.tap(find.text('milk'));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();
      expect(find.byType(CookingScreen), findsNothing);

      unawaited(router.push('/recipes/r1/cook'));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Step 1 of 2'), findsOneWidget);
    });

    testWidgets('closing without history goes to the recipe', (tester) async {
      await pumpWithRouter(tester, initialLocation: '/cook');
      expect(visited, isEmpty);
      await tester.tap(find.byTooltip('Close cooking mode'));
      await tester.pumpAndSettle();
      expect(visited, ['recipe']);
    });
  });
}
