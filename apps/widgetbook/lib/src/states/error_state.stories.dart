import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'error_state.stories.g.dart';

const meta = Meta(ErrorState.new);

const ErrorStateDefaults defaults = _Defaults(setup: Preview.phone);

final $Default = _Story(
  args: _Args(
    title: StringArg('Couldn’t load recipes'),
    message: StringArg('Check your connection and try again.'),
    retryLabel: StringArg('Try again'),
    onRetry: Arg.fixed(() {}),
  ),
);
