import 'package:units/units.dart';
import 'package:widgetbook/widgetbook.dart';

/// Amounts a recipe commonly uses, from a pinch to a dozen.
final List<Quantity> sampleQuantities = [
  Quantity(1, 8),
  Quantity(1, 4),
  Quantity(1, 3),
  Quantity(1, 2),
  Quantity(2, 3),
  Quantity(3, 4),
  Quantity.one,
  Quantity(3, 2),
  Quantity(2),
  Quantity(9, 4),
  Quantity(3),
  Quantity(4),
  Quantity(12),
  Quantity(5, 16),
];

/// A dropdown arg for a [Quantity], picking one of [sampleQuantities] and
/// labeled the way the app writes amounts.
class QuantityArg(super.value) extends SingleArg<Quantity> {
  this
    : super(
        values: sampleQuantities,
        labelBuilder: (quantity) => quantity.format(),
      );
}

/// A [QuantityArg] that can also be null.
class NullableQuantityArg(super.value) extends NullableSingleArg<Quantity> {
  this
    : super(
        values: sampleQuantities,
        labelBuilder: (quantity) => quantity.format(),
      );
}
