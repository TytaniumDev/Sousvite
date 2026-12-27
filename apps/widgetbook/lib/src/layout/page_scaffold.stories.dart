import 'package:design_system/design_system.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

part 'page_scaffold.stories.g.dart';

const meta = Meta(PageScaffold.new);

/// No Preview: the page fills the window. Scroll down to slide the app bar
/// away, and up a little to bring it back.
final $ScrollingPage = _Story(
  name: 'Scrolling page',
  args: _Args(
    title: Arg.fixed(const Text('Recipes')),
    actions: Arg.fixed([
      IconButton(
        tooltip: 'Search',
        icon: const Icon(Symbols.search_rounded),
        onPressed: () {},
      ),
    ]),
    body: Arg.fixed(
      FadingEdges(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.space2),
          children: [
            for (var i = 1; i <= 40; i++)
              ListTile(
                title: Text('Recipe $i'),
                subtitle: const Text('Scroll down, then up a little.'),
              ),
          ],
        ),
      ),
    ),
  ),
  // The app puts its Send feedback button at the end of every app bar.
  setup: (context, child, args) => PageActions(
    actions: [
      IconButton(
        tooltip: 'Send feedback',
        icon: const Icon(Symbols.feedback_rounded),
        onPressed: () {},
      ),
    ],
    child: Story.defaultSetup(context, child, args),
  ),
);
