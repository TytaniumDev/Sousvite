import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'nutrient_row.stories.g.dart';

const meta = Meta(NutrientRow.new);

const NutrientRowDefaults defaults = _Defaults(setup: Preview.phone);

final $Default = _Story(
  args: _Args(
    label: StringArg('Fiber'),
    value: DoubleArg(4.04),
    unit: StringArg('g'),
    precision: EnumArg(
      NutrientPrecision.grams,
      values: NutrientPrecision.values,
      style: const SegmentedSingleArgStyle(),
    ),
    indent: IntArg(
      0,
      style: const SliderIntArgStyle(min: 0, max: 2, divisions: 2),
    ),
  ),
);

/// Rows of a nutrition table, the way the recipe page lists them.
final $TableInCompactDensity = _Story(
  name: 'Table in compact density',
  args: _Args.fixed(label: 'Calories', value: 523.6, unit: 'kcal'),
  setup: (context, child, args) => Preview(
    child: CompactDensity(
      child: Column(
        mainAxisSize: .min,
        children: [
          child,
          const NutrientRow(label: 'Fat', value: 4.46, unit: 'g'),
          const NutrientRow(
            label: 'Saturated fat',
            value: 1.2,
            unit: 'g',
            indent: 1,
          ),
          const NutrientRow(
            label: 'Sodium',
            value: 612,
            unit: 'mg',
            precision: .whole,
          ),
        ],
      ),
    ),
  ),
);
