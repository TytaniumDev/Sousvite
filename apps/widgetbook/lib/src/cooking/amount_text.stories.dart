import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:sousvite_widgetbook/src/helpers/quantity_arg.dart';
import 'package:units/units.dart';
import 'package:widgetbook/widgetbook.dart';

part 'amount_text.stories.g.dart';

const meta = Meta(AmountText.new);

const AmountTextDefaults defaults = _Defaults(setup: Preview.fit);

final $Default = _Story(
  args: _Args(
    quantity: QuantityArg(Quantity(3, 2)),
    unit: NullableStringArg('cups'),
  ),
);

final $Range = _Story(
  args: _Args(
    quantity: QuantityArg(Quantity(2)),
    quantityMax: NullableQuantityArg(Quantity(3)),
    unitMax: NullableStringArg('Tbsp'),
  ),
);

final $Cooking = _Story(
  args: _Args(
    quantity: QuantityArg(Quantity(3, 4)),
    unit: NullableStringArg('cup'),
  ),
  builder: (context, args) => AmountText(
    quantity: args.quantity,
    unit: args.unit,
    style: context.appText.cookingAmount,
  ),
);
