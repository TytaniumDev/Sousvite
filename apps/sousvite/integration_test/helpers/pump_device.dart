import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/app.dart';

import 'e2e_device.dart';

/// Shows [device]'s app on screen. Only one device has a screen at a time;
/// the others act through their providers, as another phone would.
///
/// Text goes in through Flutter's stand-in keyboard, as in widget tests.
/// With the device's real keyboard, `enterText` changes a field without
/// telling that keyboard, which on Android later sends its old text back
/// and undoes the edit. The flows test the app, not the keyboard.
Future<void> pumpDevice(WidgetTester tester, E2eDevice device) async {
  _useScreenSize(tester);
  tester.testTextInput.register();
  addTearDown(tester.testTextInput.unregister);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: device.container,
      child: const SousviteApp(),
    ),
  );
  await tester.pumpAndSettle();
}

/// The screen size, in dp, given as `--dart-define=E2E_SCREEN_SIZE=320x568`.
/// CI runs the flows on `flutter-tester` at a phone and a tablet size. Web
/// and real devices leave it unset and use their own screen.
void _useScreenSize(WidgetTester tester) {
  const size = String.fromEnvironment('E2E_SCREEN_SIZE');
  if (size.isEmpty) return;
  final [width, height] = size.split('x').map(double.parse).toList();
  tester.view
    ..physicalSize = Size(width, height)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Pumps until [finder] finds something, such as a recipe the database is
/// still reading, for at most [timeout].
Future<void> pumpUntilFound(
  WidgetTester tester,
  Finder finder, {
  Duration timeout = const Duration(seconds: 5),
}) async {
  const step = Duration(milliseconds: 100);
  for (var waited = Duration.zero; waited < timeout; waited += step) {
    if (finder.evaluate().isNotEmpty) return;
    await tester.pump(step);
  }
  expect(finder, findsWidgets);
}

/// Taps the widget [finder] finds, after scrolling it into view, and waits
/// for the screen to settle.
Future<void> tapOn(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// Taps the app bar button [finder] finds. If the app bar has slid away
/// because the page scrolled down, first scrolls up a little to bring it
/// back, as a person would (DESIGN_SYSTEM.md §10.12).
Future<void> tapInAppBar(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 40));
    await tester.pumpAndSettle();
  }
  await tapOn(tester, finder);
}

/// Scrolls the page until [finder] is on screen, down unless [up] is set.
/// A long page builds only what is on or near the screen, so on a phone a
/// section further down doesn't exist until you scroll to it, and one you
/// scrolled past is gone until you scroll back. Scrolls the page's first
/// scrollable: the only one on a phone, and with two panes the target is
/// usually built already.
Future<void> scrollTo(
  WidgetTester tester,
  Finder finder, {
  bool up = false,
}) async {
  await tester.scrollUntilVisible(
    finder,
    up ? -100 : 100,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}
