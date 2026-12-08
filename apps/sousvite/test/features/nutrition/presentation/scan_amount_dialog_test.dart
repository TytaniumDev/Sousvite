import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/services/nutrition_api.dart';
import 'package:sousvite/features/nutrition/presentation/scan_amount_dialog.dart';

import '../../../helpers/helpers.dart';
import '../fakes.dart';

typedef _F = NutritionFixtures;

void main() {
  final tofu = _F.packaged('High Protein Tofu', servingGrams: 91);
  final ScannedProduct product = (
    food: tofu,
    imageUrl: null,
    packageGrams: 397,
  );
  late List<ScanAmount?> results;

  setUp(() => results = []);

  Future<void> open(
    WidgetTester tester, {
    ScannedProduct? scanned,
    IngredientLine? line,
  }) async {
    await tester.pumpApp(
      Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () async => results.add(
              await showScanAmountDialog(
                context,
                product: scanned ?? product,
                line: line,
              ),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }

  Finder button(String label) => find.widgetWithText(FilledButton, label);

  Future<void> press(WidgetTester tester, String label) async {
    await tester.tap(button(label));
    await tester.pumpAndSettle();
  }

  testWidgets('adds one label serving by default, in grams', (tester) async {
    await open(tester);

    expect(find.text('1 serving is 91 g'), findsOneWidget);
    expect(find.text('Adds 91 g High Protein Tofu to the recipe'), findsOne);
    await press(tester, 'Add');

    expect(results.single, (
      lineText: '91 g High Protein Tofu',
      grams: 91.0,
      packageGrams: 397.0,
    ));
  });

  testWidgets('adds the whole package, as the container picked', (
    tester,
  ) async {
    await open(tester);

    await tester.tap(find.text('Whole package'));
    await tester.pump();
    expect(find.text('1 package, 397 g'), findsOneWidget);
    expect(
      find.text('Adds 1 package High Protein Tofu to the recipe'),
      findsOne,
    );
    await tester.tap(find.widgetWithText(ChoiceChip, 'block'));
    await tester.pump();
    await press(tester, 'Add');

    expect(results.single, (
      lineText: '1 block High Protein Tofu',
      grams: 397.0,
      packageGrams: 397.0,
    ));
  });

  testWidgets('asks for the weight on the label when it is not known', (
    tester,
  ) async {
    await open(
      tester,
      scanned: (
        food: _F.packaged('Black Beans'),
        imageUrl: null,
        packageGrams: null,
      ),
      line: _F
          .line('beans', quantity: Quantity(130), unit: Unit.gram)
          .copyWith(preparation: 'drained'),
    );

    await tester.tap(find.text('Whole package'));
    await tester.pumpAndSettle();
    expect(find.text('Enter the weight on the label'), findsOneWidget);
    expect(tester.widget<FilledButton>(button('Use')).onPressed, isNull);

    await tester.enterText(
      find.widgetWithText(TextField, 'Package weight'),
      '15 oz',
    );
    await tester.tap(find.widgetWithText(ChoiceChip, 'can'));
    await tester.pump();
    expect(
      find.text('Changes the ingredient to 1 can beans, drained, 425.2 g'),
      findsOneWidget,
    );
    await press(tester, 'Use');

    final result = results.single!;
    expect(result.lineText, '1 can beans, drained');
    expect(result.grams, closeTo(425.2, 0.1));
    expect(result.packageGrams, result.grams);
  });

  testWidgets('adds an amount as typed, once it can be weighed', (
    tester,
  ) async {
    await open(tester);
    await tester.tap(find.text('Weight or volume'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, '200 g'), 'lots');
    await tester.pump();
    expect(find.text('Enter a weight, such as 200 g'), findsOneWidget);
    expect(tester.widget<FilledButton>(button('Add')).onPressed, isNull);

    await tester.enterText(find.widgetWithText(TextField, 'lots'), '7 oz');
    await tester.pump();
    await press(tester, 'Add');

    final result = results.single!;
    expect(result.lineText, '7 oz High Protein Tofu');
    expect(result.grams, closeTo(198.4, 0.1));
  });

  testWidgets('needs a name for a new line', (tester) async {
    await open(tester);

    await tester.enterText(
      find.widgetWithText(TextField, 'High Protein Tofu'),
      ' ',
    );
    await tester.pump();

    expect(tester.widget<FilledButton>(button('Add')).onPressed, isNull);
  });

  testWidgets("weighs a line's own amount for a line in the recipe", (
    tester,
  ) async {
    await open(tester, line: _F.line('tofu', quantity: Quantity(2)));

    expect(find.text('As in the recipe'), findsOneWidget);
    expect(find.text('tofu, about 182 g'), findsOneWidget);
    expect(find.text('Name in the recipe'), findsNothing);
    await press(tester, 'Use');

    expect(results.single, (lineText: null, grams: 182.0, packageGrams: 397.0));
  });

  testWidgets('offers typing and the whole package with no label weights', (
    tester,
  ) async {
    await open(
      tester,
      scanned: (
        food: _F.packaged('Oat Milk'),
        imageUrl: null,
        packageGrams: null,
      ),
      line: _F.line('milk'),
    );

    expect(find.text('As in the recipe'), findsNothing);
    expect(find.text('Whole package'), findsOneWidget);
    expect(find.text('1 serving is 91 g'), findsNothing);
    expect(find.widgetWithText(TextField, '200 g'), findsOneWidget);
  });

  testWidgets('returns nothing when cancelled', (tester) async {
    await open(tester);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(results.single, isNull);
  });
}
