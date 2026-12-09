import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite/features/recipe/application/minced_ginger.dart';

void main() {
  group('gingerRootInches', () {
    Quantity? inches(String name, {Unit? unit, String? countWord}) =>
        gingerRootInches(name: name, unit: unit, countWord: countWord);

    test('counts a knob or an inch as an inch', () {
      expect(inches('ginger', countWord: 'knob'), Quantity.one);
      expect(inches('fresh Ginger', countWord: 'Knobs'), Quantity.one);
      expect(inches('ginger', countWord: 'inch'), Quantity.one);
      expect(inches('fresh ginger', countWord: 'inches'), Quantity.one);
    });

    test('reads the size of a piece from its name', () {
      expect(inches('1-inch piece ginger', unit: Unit.piece), Quantity.one);
      expect(
        inches('2-inch) piece fresh ginger', unit: Unit.piece),
        Quantity(2),
      );
      expect(
        inches('1 1/2 inch piece ginger', unit: Unit.piece),
        Quantity(3, 2),
      );
      expect(inches('½-in. chunk ginger', countWord: 'chunk'), Quantity(1, 2));
      expect(inches('3" piece of ginger', unit: Unit.piece), Quantity(3));
    });

    test('leaves other ginger and other knobs alone', () {
      expect(inches('minced ginger', unit: Unit.tablespoon), isNull);
      expect(inches('ginger', countWord: 'knob', unit: Unit.gram), isNull);
      expect(inches('ginger', unit: Unit.piece), isNull);
      expect(inches('ginger', countWord: 'slice'), isNull);
      expect(inches('ginger'), isNull);
      expect(inches('butter', countWord: 'knob'), isNull);
      expect(inches('gingerbread', countWord: 'inch'), isNull);
    });
  });

  test('a piece of ginger root is a tablespoon of minced ginger per inch', () {
    expect(
      Amount(Quantity(2), null).asMincedGinger(Quantity(3, 2)),
      Amount(Quantity(3), Unit.tablespoon),
    );
  });
}
