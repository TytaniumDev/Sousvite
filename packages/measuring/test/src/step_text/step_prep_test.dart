import 'package:domain/domain.dart';
import 'package:measuring/measuring.dart';
import 'package:test/test.dart';

var _nextId = 0;

IngredientLine _line(String name) => IngredientLine(
  id: IngredientLineId('line-${_nextId++}'),
  recipeId: const RecipeId('recipe'),
  rawText: name,
  sortKey: const SortKey('a'),
  quantity: Quantity.one,
  name: name,
);

/// The prep [step] gives each of [lines], by name.
Map<String, List<PrepAction>> _prep(String step, List<IngredientLine> lines) {
  final byId = {for (final line in lines) line.id: line.name!};
  return {
    for (final MapEntry(:key, :value) in stepPrepActions(
      smartStepText(step, lines),
    ).entries)
      byId[key]!: value,
  };
}

void main() {
  group('stepPrepActions', () {
    test('finds a verb right before a mention', () {
      expect(
        _prep('Halve the nectarines, then add salt.', [
          _line('nectarines'),
          _line('salt'),
        ]),
        {
          'nectarines': [PrepAction.halve],
        },
      );
    });

    test('finds verbs joined by and, with an adverb', () {
      expect(_prep('Peel and thinly slice the carrots.', [_line('carrots')]), {
        'carrots': [PrepAction.peel, PrepAction.slice],
      });
    });

    test('gives a verb to every item of a list', () {
      final lines = [
        _line('nappa cabbage'),
        _line('green onions'),
        _line('red onions'),
      ];
      expect(
        _prep('Dice your nappa cabbage, green onions, and red onions.', lines),
        {
          'nappa cabbage': [PrepAction.dice],
          'green onions': [PrepAction.dice],
          'red onions': [PrepAction.dice],
        },
      );
    });

    test('stops at the end of a list or clause', () {
      final lines = [_line('tofu'), _line('broccoli'), _line('rice')];
      expect(
        _prep('Press the tofu; add the broccoli. Rinse the rice.', lines),
        {
          'tofu': [PrepAction.press],
          'rice': [PrepAction.rinse],
        },
      );
      expect(
        _prep('Cut the tofu into cubes with the broccoli.', [
          _line('tofu'),
          _line('broccoli'),
        ]),
        {
          'tofu': [PrepAction.cut],
        },
      );
    });

    test('finds a verb after a comma or a label', () {
      expect(
        _prep('Prepare the vegetables: smash the garlic, then add oil.', [
          _line('garlic'),
          _line('oil'),
        ]),
        {
          'garlic': [PrepAction.smash],
        },
      );
    });

    test('reads pat dry and squeeze', () {
      expect(_prep('Pat the salmon dry.', [_line('salmon')]), {
        'salmon': [PrepAction.patDry],
      });
      expect(_prep('Squeeze the limes.', [_line('limes')]), {
        'limes': [PrepAction.juice],
      });
    });

    test('leaves out work done in the pan', () {
      expect(
        _prep('Smash the tomatoes in the pot.', [_line('tomatoes')]),
        isEmpty,
      );
    });

    test('leaves out cutting something already cooked', () {
      expect(
        _prep('Cut the cooked salmon into cubes.', [_line('salmon')]),
        isEmpty,
      );
    });

    test('leaves out mentions after other verbs', () {
      expect(_prep('Add the onion and stir.', [_line('onion')]), isEmpty);
    });
  });
}
