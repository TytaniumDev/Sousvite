import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'padded_ink_well.stories.g.dart';

const meta = Meta(PaddedInkWell.new);

const PaddedInkWellDefaults defaults = _Defaults(setup: Preview.fit);

/// Hover or press to see the ink around the text.
final $Default = _Story(
  args: _Args(
    onTap: Arg.fixed(() {}),
    child: Arg.fixed(const Text('2 tsp')),
    horizontal: DoubleArg(AppSpacing.space2, style: padding),
    vertical: DoubleArg(AppSpacing.space2, style: padding),
    borderRadius: Arg.fixed(AppRadii.borderSm),
  ),
);

/// A slider over the paddings DESIGN_SYSTEM.md §6.5 allows, in 4 dp steps.
const padding = SliderDoubleArgStyle(
  min: PaddedInkWell.minPadding,
  max: AppSpacing.space6,
  divisions: 5,
);
