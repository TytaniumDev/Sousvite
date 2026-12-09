import 'package:ingredient_parser/ingredient_parser.dart';
import 'package:test/test.dart';

void main() {
  group('isSpice', () {
    test('finds ground spices, whole spices, and blends', () {
      for (final line in [
        '1 1/2 teaspoons garam masala',
        '1 teaspoon ground cumin',
        '1/2 teaspoon ground turmeric',
        '1 bay leaf',
        '2 small bay leaves, ripped in half',
        '1 small cinnamon stick',
        '6 star anise',
        '5 cloves',
        '1/4 teaspoon cayenne pepper (optional)',
        '1/2 tsp red pepper flakes',
        '1 tsp white pepper',
        '1/2 tbsp peppercorns',
        '1 Tbsp taco seasoning',
        '2 tsp Chinese five spice powder',
        '1 teaspoon pumpkin spice',
        '1 tsp granulated garlic powder',
        '1 teaspoon garlic powder',
        '1/2 teaspoon onion powder',
        '1 tsp mustard seeds',
        '¼ teaspoon celery salt',
      ]) {
        expect(isSpice(line), isTrue, reason: line);
      }
    });

    test('finds dried herbs, and coriander measured by the spoon', () {
      expect(isSpice('1 tsp dried basil'), isTrue);
      expect(isSpice('1 tsp dry rosemary'), isTrue);
      expect(isSpice('1 tablespoon oregano'), isTrue);
      expect(isSpice('1 teaspoon coriander'), isTrue);
    });

    test('leaves out fresh food, garlic, pastes, and the like', () {
      for (final line in [
        '1 knob ginger (about 1 inch), minced',
        '1 tsp minced ginger',
        '1 cup basil leaves',
        '1 tablespoon roughly chopped dill',
        '2 tbsp coriander, finely chopped',
        '1 tablespoon fresh oregano',
        '4 garlic cloves, minced',
        '3 cloves garlic',
        '1 tablespoon Dijon mustard',
        '2 tablespoons curry paste',
        '1 tablespoon chili oil',
        '1 teaspoon vanilla extract',
        '1/2 cup cinnamon sugar',
        '1 small curry cube',
        'Royal icing and cinnamon candies, for decorating',
        '3 tablespoons neutral oil',
        '',
      ]) {
        expect(isSpice(line), isFalse, reason: line);
      }
    });

    test('leaves out what is added to taste or at the table', () {
      expect(isSpice('Red pepper flakes, to taste'), isFalse);
      expect(isSpice('Ground cinnamon, for dusting'), isFalse);
      expect(isSpice('1 teaspoon cayenne pepper or to taste'), isTrue);
    });

    test('leaves salt and black pepper to isSaltOrPepper', () {
      expect(isSpice('1 teaspoon kosher salt'), isFalse);
      expect(isSpice('1/2 teaspoon ground black pepper'), isFalse);
    });
  });

  group('isSaltOrPepper', () {
    test('finds measured salt and black pepper', () {
      for (final line in [
        '1 1/2 teaspoons fine sea salt, more as needed',
        '1 teaspoon kosher salt, or to taste',
        '1/2 teaspoon pepper, plus more to taste',
        '1 teaspoon freshly ground black pepper',
        '1/2 tsp Black pepper',
      ]) {
        expect(isSaltOrPepper(line), isTrue, reason: line);
      }
    });

    test('leaves out peppers, salted foods, and salt to taste', () {
      for (final line in [
        '1 red bell pepper, diced',
        '1 jalapeño pepper, seeded',
        '1 cup canned no salt added black beans',
        'Salt, to taste',
        'Flaky salt, for serving',
        '2 tablespoons butter',
        '',
      ]) {
        expect(isSaltOrPepper(line), isFalse, reason: line);
      }
    });
  });
}
