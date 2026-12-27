import 'package:design_system/design_system.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'empty_state.stories.g.dart';

const meta = Meta(EmptyState.new);

const EmptyStateDefaults defaults = _Defaults(setup: Preview.phone);

final $Default = _Story(
  args: _Args(
    icon: Arg.fixed(Symbols.menu_book_rounded),
    title: StringArg('No recipes yet'),
    message: StringArg('Add one by hand or import it from a website.'),
    action: Arg.fixed(
      FilledButton(onPressed: () {}, child: const Text('Add a recipe')),
    ),
  ),
);

final $WithoutAction = _Story(
  name: 'Without action',
  args: _Args(
    icon: Arg.fixed(Symbols.search_rounded),
    title: StringArg('No matches'),
    message: StringArg('Try a different word.'),
  ),
);
