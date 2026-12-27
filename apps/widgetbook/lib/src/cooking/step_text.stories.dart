import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:units/units.dart';
import 'package:widgetbook/widgetbook.dart';

part 'step_text.stories.g.dart';

const meta = Meta(StepText.new);

const StepTextDefaults defaults = _Defaults(setup: Preview.phone);

final $Default = _Story(args: _Args(segments: Arg.fixed(segments)));

final $Editor = _Story(
  args: _Args(segments: Arg.fixed(segments), highlightAmounts: BoolArg(true)),
);

final $Cooking = _Story(
  args: _Args(segments: Arg.fixed(segments)),
  builder: (context, args) => StepText(
    segments: args.segments,
    style: context.appText.cookingStep,
    amountStyle: context.appText.cookingAmount,
  ),
);

/// A step with two amounts in its text.
final List<StepSegment> segments = [
  const StepTextSegment('Whisk in '),
  StepAmountSegment(quantity: Quantity(3, 4), unit: 'cup'),
  const StepTextSegment(' sugar until smooth, then fold in '),
  StepAmountSegment(quantity: Quantity(2), unit: 'eggs'),
  const StepTextSegment('.'),
];
