import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:sousvite_widgetbook/src/helpers/quantity_arg.dart';
import 'package:units/units.dart';
import 'package:widgetbook/widgetbook.dart';

part 'grocery_item_row.stories.g.dart';

const meta = Meta(GroceryItemRow.new);

const GroceryItemRowDefaults defaults = _Defaults(setup: Preview.phone);

/// Tap the row to check it off.
final $Default = _Story(
  args: _Args(
    name: StringArg('Black beans'),
    checked: BoolArg(false),
    onChanged: Arg.fixed((_) {}),
    quantity: NullableQuantityArg(Quantity(3, 2)),
    unit: NullableStringArg('cups'),
    sourcesLabel: NullableStringArg('Chili, Burrito bowls'),
    amountTapLabel: NullableStringArg('Show amounts by recipe'),
  ),
  builder: (context, args) => GroceryItemRow(
    name: args.name,
    checked: args.checked,
    onChanged: (checked) => args.checkedArg.update(context, checked),
    quantity: args.quantity,
    unit: args.unit,
    sourcesLabel: args.sourcesLabel,
    onAmountTap: () {},
    amountTapLabel: args.amountTapLabel,
  ),
);
