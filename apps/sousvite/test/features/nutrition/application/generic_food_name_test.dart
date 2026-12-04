import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/features/nutrition/application/generic_food_name.dart';

String _generic(String name, {String? brand}) => genericFoodName(
  Food(
    id: const FoodId('off:1'),
    source: NutritionSource.openFoodFacts,
    externalId: '1',
    name: name,
    brand: brand,
  ),
);

void main() {
  group('genericFoodName', () {
    test('keeps the name as the label writes it', () {
      expect(_generic('High Protein Tofu'), 'High Protein Tofu');
      expect(_generic('  Oat   Milk '), 'Oat Milk');
      expect(_generic('BBQ SAUCE'), 'BBQ SAUCE');
    });

    test('drops the brand at the start of the name', () {
      expect(
        _generic(
          'Wildwood Organic High Protein Tofu',
          brand: 'Wildwood Organic',
        ),
        'High Protein Tofu',
      );
      expect(
        _generic("TRADER JOE'S PEANUT BUTTER", brand: "Trader Joe's"),
        'PEANUT BUTTER',
      );
      expect(_generic('Tofu', brand: 'Wildwood'), 'Tofu');
    });

    test('keeps a word that only starts like the brand', () {
      expect(_generic('Wildwoods Tofu', brand: 'Wildwood'), 'Wildwoods Tofu');
    });

    test('drops anything in brackets or after a comma', () {
      expect(
        _generic('High Protein Tofu (Super Firm), Organic'),
        'High Protein Tofu',
      );
      expect(_generic('PEANUT BUTTER, CREAMY'), 'PEANUT BUTTER');
      expect(_generic('Granola [Family Size]'), 'Granola');
    });

    test('drops package sizes and counts', () {
      expect(_generic('Black Beans 15 oz'), 'Black Beans');
      expect(_generic('Greek Yogurt 4 x 150g'), 'Greek Yogurt');
      expect(_generic('Olive Oil 1.5 L'), 'Olive Oil');
      expect(_generic('Coconut Milk 13.5 fl oz'), 'Coconut Milk');
      expect(_generic('Eggs 12 ct'), 'Eggs');
      expect(_generic('Sparkling Water 6-pack'), 'Sparkling Water');
    });

    test('drops joining marks left at either end', () {
      expect(_generic('Tofu - 14 oz'), 'Tofu');
      expect(_generic('Brand Co. - Tofu', brand: 'Brand Co.'), 'Tofu');
    });

    test('keeps numbers that are not sizes', () {
      expect(_generic('7 Grain Bread'), '7 Grain Bread');
    });

    test('falls back to the whole name when nothing would be left', () {
      expect(_generic('Wildwood', brand: 'Wildwood'), 'Wildwood');
      expect(_generic('(Tofu)'), '(Tofu)');
      expect(_generic('400 g'), '400 g');
    });
  });
}
