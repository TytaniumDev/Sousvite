import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'macro_summary.stories.g.dart';

const meta = Meta(MacroSummary.new);

const MacroSummaryDefaults defaults = _Defaults(setup: Preview.phone);

final $Default = _Story(
  args: _Args(
    calories: DoubleArg(523.6),
    protein: DoubleArg(31.2),
    carbs: DoubleArg(48.7),
    fat: DoubleArg(4.46),
    basisLabel: StringArg('Per serving (1 of 4)'),
    labels: Arg.fixed(macroLabels),
  ),
);

/// The English labels the app passes to nutrition widgets.
const macroLabels = MacroLabels(
  calories: 'Calories',
  protein: 'Protein',
  carbs: 'Carbs',
  fat: 'Fat',
  grams: 'g',
);
