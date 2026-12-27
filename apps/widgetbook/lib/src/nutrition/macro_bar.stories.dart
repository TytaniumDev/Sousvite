import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'macro_bar.stories.g.dart';

const meta = Meta(MacroBar.new);

const MacroBarDefaults defaults = _Defaults(setup: Preview.phone);

final $Default = _Story(
  args: _Args(
    protein: DoubleArg(31, style: grams),
    carbs: DoubleArg(49, style: grams),
    fat: DoubleArg(4.5, style: grams),
  ),
);

/// A slider from 0 to 200 g in half grams.
const grams = SliderDoubleArgStyle(min: 0, max: 200, divisions: 400);
