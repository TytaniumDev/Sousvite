import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'basis_toggle.stories.g.dart';

const meta = Meta(BasisToggle.new);

const BasisToggleDefaults defaults = _Defaults(setup: Preview.fit);

/// Tap a segment to switch the basis.
final $Default = _Story(
  args: _Args(
    basis: EnumArg(
      NutritionBasis.perServing,
      values: NutritionBasis.values,
      style: const SegmentedSingleArgStyle(),
    ),
    onChanged: Arg.fixed((_) {}),
    perServingLabel: StringArg('Per serving'),
    batchLabel: StringArg('Whole batch'),
  ),
  builder: (context, args) => BasisToggle(
    basis: args.basis,
    onChanged: (basis) => args.basisArg.update(context, basis),
    perServingLabel: args.perServingLabel,
    batchLabel: args.batchLabel,
  ),
);
