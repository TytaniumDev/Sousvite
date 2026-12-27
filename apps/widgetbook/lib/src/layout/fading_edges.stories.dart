import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

part 'fading_edges.stories.g.dart';

const meta = Meta(FadingEdges.new);

// No Preview: the list fills the window, like a page's scroll view.
final $List = _Story(
  args: _Args(
    extent: DoubleArg(
      FadingEdges.defaultExtent,
      style: const SliderDoubleArgStyle(
        min: AppSpacing.space4,
        max: AppSpacing.space16,
        divisions: 12,
      ),
    ),
    child: Arg.fixed(
      ListView(
        padding: const EdgeInsets.all(AppSpacing.space4),
        children: [
          for (var i = 1; i <= 30; i++)
            ListTile(
              title: Text('Step $i'),
              subtitle: const Text('Scroll to see the edges fade.'),
            ),
        ],
      ),
    ),
  ),
);
