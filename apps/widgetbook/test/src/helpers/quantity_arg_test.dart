import 'package:flutter_test/flutter_test.dart';
import 'package:sousvite_widgetbook/src/helpers/quantity_arg.dart';
import 'package:units/units.dart';

void main() {
  group(QuantityArg, () {
    test('offers the sample quantities, labeled as the app writes them', () {
      final arg = QuantityArg(Quantity(3, 2));

      expect(arg.value, Quantity(3, 2));
      expect(arg.values, sampleQuantities);
      expect(arg.labelBuilder!(Quantity(3, 2)), Quantity(3, 2).format());
    });
  });

  group(NullableQuantityArg, () {
    test('can start empty', () {
      final arg = NullableQuantityArg(null);

      expect(arg.value, isNull);
      expect(arg.values, sampleQuantities);
      expect(arg.labelBuilder!(Quantity(1, 4)), Quantity(1, 4).format());
    });
  });

  test('sample quantities are distinct', () {
    expect(sampleQuantities.toSet(), hasLength(sampleQuantities.length));
  });
}
