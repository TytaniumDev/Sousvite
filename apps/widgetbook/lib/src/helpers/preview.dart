import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

/// Frames a story: centered, with page padding, and at most [maxWidth]
/// wide so row widgets look the way they do on a phone.
class const Preview({
  /// The component being shown.
  required final Widget child,

  /// The widest the component may be. Null lets it size itself.
  final double? maxWidth = phoneWidth,
  super.key,
}) extends StatelessWidget {
  /// A compact window's width, for widgets that fill their row.
  static const double phoneWidth = 360;

  /// A story setup that shows the story in a [Preview] at [phoneWidth],
  /// for widgets that fill their row.
  static Widget phone(
    BuildContext context,
    Widget child,
    StoryArgs<Widget> args,
  ) => Story.defaultSetup(context, Preview(child: child), args);

  /// A story setup that shows the story in a [Preview] at its own size,
  /// for chips, badges, and buttons.
  static Widget fit(
    BuildContext context,
    Widget child,
    StoryArgs<Widget> args,
  ) => Story.defaultSetup(context, Preview(maxWidth: null, child: child), args);

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.space4),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth ?? double.infinity),
        child: child,
      ),
    ),
  );
}
