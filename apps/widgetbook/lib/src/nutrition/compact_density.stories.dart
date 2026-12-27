import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:units/units.dart';
import 'package:widgetbook/widgetbook.dart';

part 'compact_density.stories.g.dart';

const meta = Meta(CompactDensity.new);

const CompactDensityDefaults defaults = _Defaults(setup: Preview.phone);

/// Compare with the same rows in the ingredient row stories, which use the
/// normal density.
final $IngredientList = _Story(
  name: 'Ingredient list',
  args: _Args(
    child: Arg.fixed(
      Column(
        mainAxisSize: .min,
        children: [
          IngredientRow(name: 'Flour', quantity: Quantity(2), unit: 'cups'),
          IngredientRow(
            name: 'Baking soda',
            quantity: Quantity(1, 2),
            unit: 'tsp',
          ),
          IngredientRow(name: 'Salt', quantity: Quantity(1, 4), unit: 'tsp'),
        ],
      ),
    ),
  ),
);
