import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:sousvite_widgetbook/src/helpers/quantity_arg.dart';
import 'package:units/units.dart';
import 'package:widgetbook/widgetbook.dart';

part 'ingredient_split_preview.stories.g.dart';

const meta = Meta(IngredientSplitPreview.new);

const IngredientSplitPreviewDefaults defaults = _Defaults(setup: Preview.phone);

final $Default = _Story(
  args: _Args(
    name: StringArg('garlic'),
    quantity: NullableQuantityArg(Quantity(2)),
    unit: NullableStringArg('cloves'),
    preparation: NullableStringArg('minced'),
    amountLabel: StringArg('Amount'),
    nameLabel: StringArg('Ingredient'),
    preparationLabel: StringArg('Preparation'),
    onEdit: Arg.fixed((_) {}),
  ),
);
