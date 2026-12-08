import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/features/nutrition/application/nutrient.dart';
import 'package:sousvite/features/nutrition/application/nutrition_math.dart';

import '../fakes.dart';

typedef _F = NutritionFixtures;

void main() {
  group('batchTotals', () {
    test('scales per-100 g values by each line weight and adds them', () {
      const oats = FoodId('oats');
      const milk = FoodId('milk');
      final totals = batchTotals(
        [_F.match('l1', 'oats', 80), _F.match('l2', 'milk', 250)],
        {
          oats: const [
            FoodNutrient(foodId: oats, nutrientCode: '208', amountPer100g: 380),
            FoodNutrient(foodId: oats, nutrientCode: '203', amountPer100g: 13),
            // Not a nutrient the app shows.
            FoodNutrient(foodId: oats, nutrientCode: '999', amountPer100g: 1),
          ],
          milk: const [
            FoodNutrient(foodId: milk, nutrientCode: '208', amountPer100g: 60),
          ],
        },
      );

      expect(totals, {Nutrient.calories: 304 + 150, Nutrient.protein: 10.4});
    });

    test('adds nothing for a food without nutrients', () {
      expect(batchTotals([_F.match('l1', 'x', 100)], const {}), isEmpty);
    });
  });

  test('nutrientsIn scales one food to a weight', () {
    const butter = FoodId('butter');
    expect(
      nutrientsIn(32, const [
        FoodNutrient(foodId: butter, nutrientCode: '208', amountPer100g: 600),
        FoodNutrient(foodId: butter, nutrientCode: '204', amountPer100g: 50),
        // Not a nutrient the app shows.
        FoodNutrient(foodId: butter, nutrientCode: '999', amountPer100g: 1),
      ]),
      {Nutrient.calories: 192, Nutrient.fat: 16},
    );
  });

  group('perServing', () {
    test('divides the batch', () {
      expect(perServing({Nutrient.calories: 600}, Quantity(4)), {
        Nutrient.calories: 150,
      });
    });

    test('keeps the batch for zero servings', () {
      expect(perServing({Nutrient.fat: 10}, Quantity.zero), {Nutrient.fat: 10});
    });
  });

  group('estimateGrams', () {
    final cup = FoodPortion(
      id: const FoodPortionId('p1'),
      foodId: const FoodId('oats'),
      amount: Quantity(1, 2),
      unit: Unit.cup,
      gramWeight: 40,
    );
    const egg = FoodPortion(
      id: FoodPortionId('p2'),
      foodId: FoodId('egg'),
      amount: Quantity.one,
      gramWeight: 50,
      description: '1 large egg',
    );

    test('converts weights directly', () {
      expect(
        estimateGrams(_F.line('l', quantity: Quantity(2), unit: .pound), []),
        closeTo(907.18, 0.01),
      );
      expect(
        estimateGrams(
          _F.line('l', quantity: Quantity(1, 2), unit: .kilogram),
          [],
        ),
        500,
      );
    });

    test('weighs the middle of a range', () {
      final range = _F
          .line('l', quantity: Quantity(2), unit: .pound)
          .copyWith(quantityMax: Quantity(3));
      expect(estimateGrams(range, []), closeTo(1133.98, 0.01));
    });

    test('uses a portion in the same unit', () {
      expect(
        estimateGrams(_F.line('l', quantity: Quantity(1), unit: .cup), [cup]),
        80,
      );
      expect(estimateGrams(_F.line('l', quantity: Quantity(2)), [egg]), 100);
    });

    test('converts to a portion in another volume unit', () {
      // 1 tsp is 1/48 cup; half a cup weighs 40 g.
      expect(
        estimateGrams(_F.line('l', quantity: Quantity(1), unit: .teaspoon), [
          cup,
        ]),
        closeTo(5 / 3, 1e-9),
      );
    });

    test('uses the density of the food, else of the ingredient', () {
      final oneCup = _F.line('flour', quantity: Quantity(1), unit: .cup);
      expect(
        estimateGrams(oneCup, const [], foodName: 'Sugars, granulated'),
        closeTo(201.1, 0.1),
      );
      expect(estimateGrams(oneCup, const []), closeTo(125.4, 0.1));
      expect(
        estimateGrams(oneCup, const [], foodName: 'Mystery food'),
        closeTo(125.4, 0.1),
      );
    });

    test('is null without an amount, a portion, or a density', () {
      expect(estimateGrams(_F.line('l'), [cup]), isNull);
      expect(
        estimateGrams(_F.line('l', quantity: Quantity(1), unit: .cup), [
          cup.copyWith(amount: Quantity.zero),
        ]),
        isNull,
      );
    });
  });

  group('containers', () {
    const beans = FoodId('beans');
    final can = packagePortion(beans, word: 'can', grams: 425);
    const serving = FoodPortion(
      id: FoodPortionId('serving'),
      foodId: beans,
      amount: Quantity.one,
      gramWeight: 130,
    );
    IngredientLine cans(String text, int count) => _F
        .line('beans', quantity: Quantity(count))
        .copyWith(rawText: text, countWord: 'can');

    test('a count of cans weighs the can before any other portion', () {
      expect(estimateGrams(cans('2 cans beans', 2), [serving, can]), 850);
      expect(estimateGrams(cans('1 can beans', 1), [serving]), 130);
    });

    test("a can's size in the line comes first", () {
      expect(
        estimateGrams(cans('2 (15 oz) cans beans', 2), [can]),
        closeTo(850.5, 0.1),
      );
    });

    test('packagePortion is one container, replacing the old one', () {
      expect(can.description, '1 can');
      expect(can.amount, Quantity.one);
      expect(can.unit, isNull);
      final heavier = packagePortion(beans, word: 'can', grams: 800);
      expect(withPortion([serving, can], heavier), [heavier, serving]);
    });

    test('containerWord keeps only containers', () {
      expect(containerWord('can'), 'can');
      expect(containerWord('clove'), isNull);
      expect(containerWord(null), isNull);
    });
  });

  test('amountChanged looks at the amount, not the name', () {
    final line = _F.line('beans', quantity: Quantity(130), unit: .gram);
    expect(amountChanged(line, line.copyWith(name: 'Black beans')), isFalse);
    expect(amountChanged(line, line.copyWith(quantity: Quantity(1))), isTrue);
    expect(amountChanged(line, line.copyWith(unit: .ounce)), isTrue);
    final can = line.copyWith(unit: null, countWord: 'can');
    expect(amountChanged(can, can.copyWith(rawText: '1 (15 oz) can')), isTrue);
  });

  test('amountGrams weighs an amount without a line', () {
    expect(amountGrams(Amount(Quantity(200), .gram), const []), 200);
    expect(
      amountGrams(Amount(Quantity(1), .cup), const [], ingredientName: 'flour'),
      closeTo(125.4, 0.1),
    );
    expect(amountGrams(Amount(Quantity(1), .cup), const []), isNull);
  });

  test('Nutrient finds nutrients by USDA number', () {
    expect(Nutrient.fromCode('203'), Nutrient.protein);
    expect(Nutrient.fromCode('000'), isNull);
    expect(Nutrient.sugars.parent, Nutrient.carbs);
  });
}
