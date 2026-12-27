import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:sousvite_widgetbook/src/helpers/quantity_arg.dart';
import 'package:units/units.dart';
import 'package:widgetbook/widgetbook.dart';

part 'serving_stepper.stories.g.dart';

const meta = Meta(ServingStepper.new);

const ServingStepperDefaults defaults = _Defaults(setup: Preview.fit);

/// Tap the buttons to change the servings.
final $Default = _Story(
  args: _Args(
    servings: QuantityArg(Quantity(4)),
    unit: StringArg('servings'),
    onChanged: Arg.fixed((_) {}),
    decreaseLabel: StringArg('Fewer servings'),
    increaseLabel: StringArg('More servings'),
    max: NullableQuantityArg(Quantity(12)),
  ),
  builder: (context, args) => ServingStepper(
    servings: args.servings,
    unit: args.unit,
    onChanged: (servings) => args.servingsArg.update(context, servings),
    decreaseLabel: args.decreaseLabel,
    increaseLabel: args.increaseLabel,
    min: args.min,
    max: args.max,
  ),
);
