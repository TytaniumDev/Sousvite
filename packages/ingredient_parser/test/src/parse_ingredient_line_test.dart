import 'package:domain/domain.dart';
import 'package:ingredient_parser/ingredient_parser.dart';
import 'package:test/test.dart';

/// Most cases are in the corpus (test/fixtures); these show the API.
void main() {
  group('parseIngredientLine', () {
    test('splits amount, unit, name, and preparation', () {
      expect(
        parseIngredientLine('1 ½ cups rolled oats, chopped'),
        ParsedLine(
          text: '1 ½ cups rolled oats, chopped',
          quantity: Quantity(3, 2),
          unit: .cup,
          name: 'rolled oats',
          preparation: 'chopped',
        ),
      );
    });

    test('keeps the line as written', () {
      expect(parseIngredientLine('  2  eggs ').text, '  2  eggs ');
    });

    test('reports count words separately from units', () {
      final line = parseIngredientLine('1 (15 oz) can black beans, drained');

      expect(line.unit, isNull);
      expect(line.countWord, 'can');
      expect(line.package, ParsedAmount(quantity: Quantity(15), unit: .ounce));
    });

    test('finds headings', () {
      expect(parseIngredientLine('For the sauce:').heading, 'sauce');
      expect(parseIngredientLine('Dressing:').heading, 'Dressing');
      expect(parseIngredientLine('2 cups:').isHeading, isFalse);
    });

    test('parses a line without an amount', () {
      final line = parseIngredientLine('Salt to taste');

      expect(line.quantity, isNull);
      expect(line.name, 'Salt');
      expect(line.preparation, 'to taste');
    });

    test('parses an empty line', () {
      expect(parseIngredientLine(''), const ParsedLine(text: ''));
    });

    test('reads a note after the amount in another unit', () {
      final line = parseIngredientLine('1 cup (240 ml, warm) milk');

      expect(
        line.alternate,
        ParsedAmount(quantity: Quantity(240), unit: .milliliter),
      );
      expect(line.name, 'milk');
      expect(line.preparation, 'warm');
    });

    test('reads the rest as a note when the parenthesis is not closed', () {
      final line = parseIngredientLine('1 cup (240 ml, warm milk');

      expect(
        line.alternate,
        ParsedAmount(quantity: Quantity(240), unit: .milliliter),
      );
      expect(line.name, isNull);
      expect(line.preparation, 'warm milk');
    });

    test('reads a container size with a note after the name', () {
      final line = parseIngredientLine('1 can black beans (15 oz, drained)');

      expect(line.package, ParsedAmount(quantity: Quantity(15), unit: .ounce));
      expect(line.name, 'black beans');
      expect(line.preparation, 'drained');
    });

    test('drops commas at the end of the name', () {
      expect(parseIngredientLine('2 eggs,').name, 'eggs');
    });

    group('per serving', () {
      test('reads an amount for one serving', () {
        final line = parseIngredientLine('4 slices bread per serving');

        expect(line.perServing, isTrue);
        expect(line.quantity, Quantity(4));
        expect(line.countWord, 'slice');
        expect(line.name, 'bread');
        expect(line.preparation, isNull);
        expect(line.text, '4 slices bread per serving');
      });

      test('reads the ways people write it', () {
        for (final text in [
          '1/2 avocado each serving',
          '1/2 avocado for each person',
          '1/2 avocado, per serving',
          '1/2 avocado /serving',
          '1/2 avocado per portion',
          '1/2 avocado PER PERSON',
        ]) {
          final line = parseIngredientLine(text);
          expect(line.perServing, isTrue, reason: text);
          expect(line.name, 'avocado', reason: text);
          expect(line.quantity, Quantity(1, 2), reason: text);
        }
      });

      test('keeps the notes around it', () {
        final line = parseIngredientLine('1/2 avocado per serving, sliced');

        expect(line.perServing, isTrue);
        expect(line.name, 'avocado');
        expect(line.preparation, 'sliced');
        expect(
          parseIngredientLine('1 cup rice, cooked, per serving').preparation,
          'cooked',
        );
      });

      test('leaves a note in parentheses alone', () {
        final line = parseIngredientLine(
          '640g rice (160g per serving, about 220g uncooked)',
        );

        expect(line.perServing, isFalse);
        expect(line.quantity, Quantity(640));
        expect(line.preparation, '160g per serving, about 220g uncooked');
      });

      test('can be checked without parsing the rest', () {
        expect(isPerServing('4 slices bread per serving'), isTrue);
        expect(isPerServing('4 slices bread'), isFalse);
      });

      test('switches a line to per serving and back', () {
        for (final (batch, perServing) in [
          ('4 slices bread', '4 slices bread per serving'),
          ('1/2 avocado, sliced', '1/2 avocado per serving, sliced'),
          (
            '1 can (15 oz, drained) beans, rinsed',
            '1 can (15 oz, drained) beans per serving, rinsed',
          ),
        ]) {
          expect(togglePerServing(batch), perServing);
          expect(togglePerServing(perServing), batch);
        }
        expect(togglePerServing('1 egg each serving'), '1 egg');
      });

      test('needs the words on their own', () {
        expect(
          parseIngredientLine('1 cup chopped peppers').perServing,
          isFalse,
        );
        expect(parseIngredientLine('2 servings pasta').perServing, isFalse);
        expect(
          parseIngredientLine('1 cup per serving sauce').perServing,
          isFalse,
        );
      });
    });
  });
}
