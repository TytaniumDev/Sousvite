import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:units/units.dart';
import 'package:widgetbook/widgetbook.dart';

part 'measuring_guide.stories.g.dart';

const meta = Meta(MeasuringGuide.new);

const MeasuringGuideDefaults defaults = _Defaults(setup: Preview.phone);

final $Default = _Story(
  args: _Args(
    tools: SingleArg(
      toolSets.first,
      values: toolSets,
      labelBuilder: (tools) => tools
          .map((tool) => '${tool.quantity.format()} ${tool.unit}')
          .join(' + '),
    ),
    label: NullableStringArg('Use'),
  ),
);

final $Cooking = _Story(
  args: _Args(tools: Arg.fixed(toolSets.first)),
  builder: (context, args) => MeasuringGuide(
    tools: args.tools,
    style: context.appText.cookingIngredient,
  ),
);

/// Sets of tools a measuring guide might suggest, from one spoon to four.
final toolSets = <List<MeasuringGuideTool>>[
  [
    (quantity: Quantity(1, 2), unit: 'cup'),
    (quantity: Quantity(1, 4), unit: 'cup'),
  ],
  [(quantity: Quantity.one, unit: 'Tbsp')],
  [
    (quantity: Quantity.one, unit: 'cup'),
    (quantity: Quantity(1, 3), unit: 'cup'),
    (quantity: Quantity.one, unit: 'Tbsp'),
    (quantity: Quantity(1, 2), unit: 'tsp'),
  ],
];
