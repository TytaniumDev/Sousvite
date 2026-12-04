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
    test('lowercases the name the way recipes write it', () {
      expect(_generic('High Protein Tofu'), 'high protein tofu');
      expect(_generic('  Oat   Milk '), 'oat milk');
    });

    test('lowercases a name written all in capitals', () {
      expect(_generic('HIGH PROTEIN TOFU'), 'high protein tofu');
      expect(_generic('BBQ SAUCE'), 'bbq sauce');
    });

    test('keeps acronyms in a mixed-case name', () {
      expect(_generic('Kansas City BBQ Sauce'), 'kansas city BBQ sauce');
      expect(_generic('A Pinch of Salt'), 'a pinch of salt');
    });

    test('drops the brand at the start of the name', () {
      expect(
        _generic(
          'Wildwood Organic High Protein Tofu',
          brand: 'Wildwood Organic',
        ),
        'high protein tofu',
      );
      expect(
        _generic("TRADER JOE'S PEANUT BUTTER", brand: "Trader Joe's"),
        'peanut butter',
      );
      expect(_generic('Tofu', brand: 'Wildwood'), 'tofu');
    });

    test('keeps a word that only starts like the brand', () {
      expect(_generic('Wildwoods Tofu', brand: 'Wildwood'), 'wildwoods tofu');
    });

    test('drops anything in brackets or after a comma', () {
      expect(
        _generic('High Protein Tofu (Super Firm), Organic'),
        'high protein tofu',
      );
      expect(_generic('PEANUT BUTTER, CREAMY'), 'peanut butter');
      expect(_generic('Granola [Family Size]'), 'granola');
    });

    test('drops package sizes and counts', () {
      expect(_generic('Black Beans 15 oz'), 'black beans');
      expect(_generic('Greek Yogurt 4 x 150g'), 'greek yogurt');
      expect(_generic('Olive Oil 1.5 L'), 'olive oil');
      expect(_generic('Coconut Milk 13.5 fl oz'), 'coconut milk');
      expect(_generic('Eggs 12 ct'), 'eggs');
      expect(_generic('Sparkling Water 6-pack'), 'sparkling water');
    });

    test('drops joining marks left at either end', () {
      expect(_generic('Tofu - 14 oz'), 'tofu');
      expect(_generic('Brand Co. - Tofu', brand: 'Brand Co.'), 'tofu');
    });

    test('keeps numbers that are not sizes', () {
      expect(_generic('7 Grain Bread'), '7 grain bread');
    });

    test('falls back to the whole name when nothing would be left', () {
      expect(_generic('Wildwood', brand: 'Wildwood'), 'wildwood');
      expect(_generic('(Tofu)'), '(tofu)');
      expect(_generic('400 g'), '400 g');
    });
  });
}
