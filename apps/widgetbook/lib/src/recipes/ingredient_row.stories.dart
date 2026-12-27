import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:sousvite_widgetbook/src/helpers/quantity_arg.dart';
import 'package:units/units.dart';
import 'package:widgetbook/widgetbook.dart';

part 'ingredient_row.stories.g.dart';

const meta = Meta(IngredientRow.new);

const IngredientRowDefaults defaults = _Defaults(setup: Preview.phone);

final $ReadOnly = _Story(
  name: 'Read-only',
  args: _Args(
    name: StringArg('Flour'),
    quantity: NullableQuantityArg(Quantity(9, 4)),
    unit: NullableStringArg('cups'),
    preparation: NullableStringArg('sifted'),
  ),
);

/// Tap the row to check it off.
final $WithCheckbox = _Story(
  name: 'With checkbox',
  args: _Args(
    name: StringArg('Yellow onion'),
    quantity: NullableQuantityArg(Quantity.one),
    preparation: NullableStringArg('finely diced'),
  ),
  builder: (context, args) => IngredientRow(
    name: args.name,
    quantity: args.quantity,
    preparation: args.preparation,
    checked: args.checked,
    onChanged: (checked) => args.checkedArg.update(context, checked),
    checkStyle: args.checkStyle,
  ),
);

final $WithMeasuringGuide = _Story(
  name: 'With measuring guide',
  args: _Args(
    name: StringArg('Kosher salt'),
    quantity: NullableQuantityArg(Quantity(3, 2)),
    unit: NullableStringArg('tsp'),
    guide: Arg.fixed(
      MeasuringGuide(
        label: 'Use',
        tools: [(quantity: Quantity(1, 2), unit: 'Tbsp')],
      ),
    ),
  ),
);

/// Tap the amount to switch between cloves and jarred garlic.
final $WithTappableAmount = _Story(
  name: 'With tappable amount',
  args: _Args(
    name: StringArg('garlic'),
    quantity: NullableQuantityArg(Quantity(3)),
    unit: NullableStringArg('cloves'),
    preparation: NullableStringArg('minced'),
  ),
  builder: (context, args) {
    final jarred = args.unit == 'tsp';
    return IngredientRow(
      name: args.name,
      quantity: args.quantity,
      unit: args.unit,
      preparation: args.preparation,
      onAmountTap: () {
        args.quantityArg?.update(
          context,
          jarred ? Quantity(3) : Quantity(3, 2),
        );
        args.unitArg?.update(context, jarred ? 'cloves' : 'tsp');
      },
      amountTapLabel: jarred
          ? 'Show as garlic cloves'
          : 'Show as jarred garlic',
    );
  },
);

final $WithRangeAndNote = _Story(
  name: 'With range and note',
  args: _Args(
    name: StringArg('lime juice'),
    quantity: NullableQuantityArg(Quantity(2)),
    quantityMax: NullableQuantityArg(Quantity(3)),
    unitMax: NullableStringArg('Tbsp'),
    note: NullableStringArg('juice'),
  ),
);
