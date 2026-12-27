import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'section_header.stories.g.dart';

const meta = Meta(SectionHeader.new);

const SectionHeaderDefaults defaults = _Defaults(setup: Preview.phone);

final $Default = _Story(
  args: _Args(
    title: StringArg('Prep'),
    countLabel: NullableStringArg('3 steps'),
  ),
);

/// The drag handle only needs a reorderable list once a drag starts.
final $Reorderable = _Story(
  name: 'Reorderable (editor)',
  args: _Args(
    title: StringArg('Prep'),
    countLabel: NullableStringArg('3 steps'),
    reorderIndex: NullableIntArg(0),
    reorderLabel: NullableStringArg('Reorder Prep'),
  ),
);
