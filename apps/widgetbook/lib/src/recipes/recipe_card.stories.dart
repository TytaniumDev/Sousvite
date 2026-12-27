import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'recipe_card.stories.g.dart';

const meta = Meta(RecipeCard.new);

/// A card in a two-column grid on a phone is about 200 dp wide.
const RecipeCardDefaults defaults = _Defaults(setup: _setup);

Widget _setup(BuildContext context, Widget child, RecipeCardArgs args) =>
    Story.defaultSetup(context, Preview(maxWidth: 200, child: child), args);

final $Default = _Story(
  args: _Args(
    title: StringArg('Weeknight chili'),
    totalTimeLabel: NullableStringArg('45 min'),
    caloriesLabel: NullableStringArg('520 kcal'),
    badges: Arg.fixed(const [ShareBadge(kind: .joint, label: 'Shared')]),
    onTap: Arg.fixed(() {}),
  ),
);

final $Experiment = _Story(
  args: _Args(
    title: StringArg('Weeknight chili, less salt'),
    totalTimeLabel: NullableStringArg('45 min'),
    badges: Arg.fixed(const [ExperimentBadge(label: 'Experiment')]),
    onTap: Arg.fixed(() {}),
  ),
);
