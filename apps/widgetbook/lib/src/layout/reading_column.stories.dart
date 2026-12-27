import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

part 'reading_column.stories.g.dart';

const meta = Meta(ReadingColumn.new);

/// No Preview: the column fills the window, so pick a tablet or desktop in
/// the Viewport addon to see it center.
final $Page = _Story(
  args: _Args(
    maxWidth: DoubleArg(
      ReadingColumn.readingWidth,
      style: const SliderDoubleArgStyle(
        min: ReadingColumn.formWidth,
        max: ReadingColumn.readingWidth,
        divisions: 8,
      ),
    ),
    builder: Arg.fixed(
      (context, insets) => ListView(
        padding: insets + const EdgeInsets.all(AppSpacing.space4),
        children: [
          Text(
            'Sign in to sync your recipes across your devices and share '
            'them. Everything else works without an account.',
            style: context.textStyles.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.space6),
          FilledButton.tonal(
            onPressed: () {},
            child: const Text('Sign in with Google'),
          ),
          const SizedBox(height: AppSpacing.space3),
          FilledButton.tonal(
            onPressed: () {},
            child: const Text('Sign in with Apple'),
          ),
        ],
      ),
    ),
  ),
);
