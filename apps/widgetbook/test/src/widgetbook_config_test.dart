import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/widgetbook_config.dart';
import 'package:widgetbook/widgetbook.dart';

void main() {
  final components = widgetbookConfig.components;

  /// Builds [story] the way Widgetbook shows it, with every addon at its
  /// first setting unless [modes] picks another.
  Widget buildStory(Story story, {List<Mode<Object?>>? modes}) => Builder(
    builder: (context) =>
        story.buildWithConfig(context, widgetbookConfig, modes: modes),
  );

  group('widgetbookConfig', () {
    test('has a component for each design_system component', () {
      // DESIGN_SYSTEM.md §9.2 has 27 components. When you add one to
      // design_system, add a `<name>.stories.dart` file for it too.
      final names = components.map((component) => component.name);
      expect(names, hasLength(27));
      expect(names.toSet(), hasLength(names.length));
    });

    for (final component in components) {
      for (final story in component.stories) {
        testWidgets('builds ${story.path}', (tester) async {
          await tester.pumpWidget(buildStory(story));
          // Some stories animate forever (the syncing icon, a running
          // timer), so pump frames instead of settling.
          await tester.pump(const Duration(seconds: 1));

          expect(
            find.byWidgetPredicate(
              (widget) => '${widget.runtimeType}' == component.name,
            ),
            findsWidgets,
          );
          expect(tester.takeException(), isNull);
        });
      }
    }

    test('starts every dropdown arg at one of its options', () {
      // A dropdown whose value isn't an option shows up empty.
      for (final component in components) {
        for (final story in component.stories) {
          for (final arg in story.args.list.nonNulls) {
            final (values, value) = switch (arg) {
              SingleArg(:final values, :final value) => (values, value),
              NullableSingleArg(:final values, :final value) => (values, value),
              _ => (null, null),
            };
            if (values == null || value == null) continue;
            expect(
              values,
              contains(value),
              reason: '${story.path} ${arg.name}',
            );
          }
        }
      }
    });

    testWidgets("updates a story's args when its widget calls back", (
      tester,
    ) async {
      // Wide enough for the navigation, the story, and the args panel.
      tester.view
        ..physicalSize = const Size(1600, 1000)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final story = components
          .singleWhere((component) => component.name == 'BasisToggle')
          .stories
          .single;
      runWidgetbook(
        Config(
          initialRoute: '/?path=${story.path}',
          components: components,
          addons: widgetbookConfig.addons,
        ),
      );
      await tester.pump();

      final toggle = find.byType(BasisToggle);
      expect(
        tester.widget<BasisToggle>(toggle).basis,
        NutritionBasis.perServing,
      );

      await tester.tap(
        find.descendant(of: toggle, matching: find.text('Whole batch')),
      );
      await tester.pump();

      expect(tester.widget<BasisToggle>(toggle).basis, NutritionBasis.batch);
    });

    testWidgets('shows a story at a desktop viewport', (tester) async {
      final story = components
          .singleWhere((component) => component.name == 'ReadingColumn')
          .stories
          .single;
      await tester.pumpWidget(
        buildStory(story, modes: [ViewportMode(MacosViewports.macbookPro)]),
      );

      // The viewport is wider than the column, so the column is centered
      // between equal insets instead of filling the viewport.
      Finder inColumn(Type type) => find
          .descendant(
            of: find.byType(ReadingColumn),
            matching: find.byType(type),
          )
          .first;
      expect(
        MediaQuery.sizeOf(tester.element(inColumn(ListView))).width,
        MacosViewports.macbookPro.maxWidth,
      );
      final list = tester.getRect(inColumn(ListView));
      final button = tester.getRect(inColumn(FilledButton));
      expect(button.width, lessThan(list.width / 2));
      expect(button.center.dx, closeTo(list.center.dx, 1));
    });

    test('offers a viewport for each window size class', () {
      expect(
        viewports
            .where((viewport) => viewport != Viewports.none)
            .map((viewport) => WindowSizeClass.fromWidth(viewport.maxWidth))
            .toSet(),
        WindowSizeClass.values.toSet(),
      );
    });

    test('offers the four app themes', () {
      expect(themes.keys, ['Light', 'Dark', 'Cooking light', 'Cooking dark']);
      expect(
        themes['Cooking dark']!.colorScheme,
        AppTheme.cooking(.dark).colorScheme,
      );
    });
  });
}
