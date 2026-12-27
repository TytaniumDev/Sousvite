import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'experiment_badge.stories.g.dart';

const meta = Meta(ExperimentBadge.new);

const ExperimentBadgeDefaults defaults = _Defaults(setup: Preview.fit);

final $Default = _Story(args: _Args(label: StringArg('Experiment')));
