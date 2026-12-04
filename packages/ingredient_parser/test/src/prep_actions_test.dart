import 'package:domain/domain.dart';
import 'package:ingredient_parser/ingredient_parser.dart';
import 'package:test/test.dart';

void main() {
  group('prepActions', () {
    test('finds prep after the name, in order', () {
      expect(prepActions('1 large onion, chopped'), [PrepAction.chop]);
      expect(prepActions('2 jalapeños, seeded or not, thinly sliced'), [
        PrepAction.seed,
        PrepAction.slice,
      ]);
      expect(
        prepActions(
          '1 small (2-pound) butternut squash, peeled, seeded and cut into '
          '3/4-inch cubes',
        ),
        [PrepAction.peel, PrepAction.seed, PrepAction.cut, PrepAction.cube],
      );
    });

    test('finds prep before the name', () {
      expect(prepActions('3/4 cup chopped cilantro'), [PrepAction.chop]);
      expect(prepActions('1 tablespoon finely grated fresh ginger'), [
        PrepAction.grate,
      ]);
      expect(prepActions('Torn fresh basil leaves'), [PrepAction.tear]);
    });

    test('finds prep in parentheses and odd spacing', () {
      expect(prepActions('5 cloves  garlic (minced)'), [PrepAction.mince]);
      expect(prepActions('1/3 cup quinoa (rinsed)'), [PrepAction.rinse]);
    });

    test('names each kind of prep', () {
      const cases = {
        'Juice of 1 lime': PrepAction.juice,
        '1 lemon, juiced': PrepAction.juice,
        '2 tablespoons fresh lime juice': PrepAction.juice,
        '½ large lemon, for juicing': PrepAction.juice,
        '1 teaspoon lemon zest': PrepAction.zest,
        '1 lemon, zested': PrepAction.zest,
        '1 red bell pepper, julienned': PrepAction.julienne,
        '1 cup cherry tomatoes, halved': PrepAction.halve,
        '8 tomatoes, quartered': PrepAction.quarter,
        'Lemon wedges': PrepAction.cut,
        '1 jalapeño, sliced into rings': PrepAction.slice,
        '150g white cabbage, finely shredded': PrepAction.shred,
        'Shaved ricotta salata': PrepAction.shave,
        '2 zucchini, spiralized': PrepAction.spiralize,
        '2 apples, cored': PrepAction.core,
        '1 cup cherries, pitted': PrepAction.pit,
        '1 bunch kale, stemmed': PrepAction.stem,
        '8 ounces brussels sprouts, trimmed': PrepAction.trim,
        '1 pound shrimp, deveined': PrepAction.devein,
        '1 lb shrimp, shells removed': PrepAction.peel,
        '1 cup crushed walnuts': PrepAction.crush,
        '4 garlic cloves, smashed': PrepAction.smash,
        '3 ripe bananas, mashed': PrepAction.mash,
        '1 block tofu, pressed': PrepAction.press,
        '150 g almonds, fresh ground': PrepAction.grind,
        '1 can beans, drained': PrepAction.drain,
        '1/2 cup cottage cheese, strained': PrepAction.strain,
        '4 salmon fillets, patted dry': PrepAction.patDry,
        '2 eggs, lightly beaten': PrepAction.beat,
        '1 egg (egg white only)': PrepAction.separate,
        '1 cup butter, melted': PrepAction.melt,
        '1/2 cup butter, softened': PrepAction.soften,
        '4 ounces cream cheese, at room temperature':
            PrepAction.roomTemperature,
        '1 cup frozen peas, thawed': PrepAction.thaw,
        '1 cup cashews, soaked overnight': PrepAction.soak,
        '1/4 cup toasted pecans': PrepAction.toast,
        '2 cups cooked jasmine rice': PrepAction.cook,
      };
      for (final MapEntry(key: line, value: action) in cases.entries) {
        expect(prepActions(line), [action], reason: line);
      }
    });

    test('reads a volume of fresh ginger or garlic as minced', () {
      expect(prepActions('1 tsp fresh ginger'), [PrepAction.mince]);
      expect(prepActions('2 tablespoons of fresh garlic'), [PrepAction.mince]);
    });

    test('leaves out foods bought that way', () {
      for (final line in [
        '1 teaspoon ground cumin',
        '1 lb ground turkey',
        '1/2 teaspoon crushed red pepper',
        '1 (28-ounce) can whole peeled plum tomatoes',
        '1 4-ounce can diced green chiles',
        '1 (15-oz) can diced fire-roasted tomatoes',
        '1 tablespoon toasted sesame oil',
        '1 cup sliced almonds',
        '1 cup shredded cheddar cheese',
        '20 oz frozen shredded hash browns',
        '1/2 cup chopped jarred sun-dried tomatoes in oil',
        '90 g candied orange peel',
        '2 chicken bouillon cubes',
        '1/4 cup roasted salted peanuts',
      ]) {
        expect(prepActions(line), isEmpty, reason: line);
      }
    });

    test('counts a product word after a comma as prep', () {
      expect(prepActions('2 tomatoes, diced'), [PrepAction.dice]);
      expect(prepActions('1/4 cup roasted salted peanuts, chopped'), [
        PrepAction.chop,
      ]);
    });

    test('leaves pepper ground at the table out', () {
      expect(prepActions('Freshly ground black pepper'), isEmpty);
      expect(prepActions('Black pepper, ground fresh from the mill'), isEmpty);
    });

    test('finds nothing in plain lines', () {
      expect(prepActions('1 tsp salt'), isEmpty);
      expect(prepActions('1 can coconut milk'), isEmpty);
      expect(prepActions('   '), isEmpty);
    });
  });
}
