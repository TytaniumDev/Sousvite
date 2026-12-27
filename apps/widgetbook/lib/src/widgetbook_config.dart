import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/components.g.dart';
import 'package:widgetbook/widgetbook.dart';

/// The Widgetbook: every design_system component in the app's four themes
/// (DESIGN_SYSTEM.md §3), at any text scale, on phone, tablet, and desktop
/// viewports.
///
/// The components come from the `*.stories.dart` files under `lib/src/`,
/// collected by Widgetbook's generator into `components.g.dart`.
final Config widgetbookConfig = Config(
  components: components,
  addons: [
    MaterialThemeAddon(themes),
    // DESIGN_SYSTEM.md §12 asks every screen to work at 200%.
    TextScaleAddon(),
    AlignmentAddon(),
    ViewportAddon(viewports),
  ],
);

/// Light, dark, and the high-contrast cooking variants of each.
final Map<String, ThemeData> themes = {
  'Light': AppTheme.light(),
  'Dark': AppTheme.dark(),
  'Cooking light': AppTheme.cooking(.light),
  'Cooking dark': AppTheme.cooking(.dark),
};

/// A phone, tablets, and a laptop, so every window size class
/// (DESIGN_SYSTEM.md §6.3) has at least one. None shows the story in the
/// whole workbench.
const List<ViewportData> viewports = [
  Viewports.none,
  IosViewports.iPhone13,
  IosViewports.iPad,
  IosViewports.iPad12InchesGen4,
  AndroidViewports.mediumTablet,
  AndroidViewports.largeTablet,
  MacosViewports.macbookPro,
];
