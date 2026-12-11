import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/library/presentation/slide_on_move.dart';

void main() {
  final sliding = GlobalKey();

  /// A column of a 100 dp box, if [withFirst], above the sliding one.
  Future<void> pumpColumn(
    WidgetTester tester, {
    required bool withFirst,
    bool disableAnimations = false,
    VoidCallback? onTap,
  }) => tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(disableAnimations: disableAnimations),
      child: Directionality(
        textDirection: .ltr,
        child: ListView(
          children: [
            if (withFirst) const SizedBox(height: 100),
            SlideOnMove(
              key: sliding,
              child: GestureDetector(
                onTap: onTap,
                child: const SizedBox(height: 50, child: Text('Tile')),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  double shownTop(WidgetTester tester) =>
      tester.getTopLeft(find.text('Tile')).dy;

  group(SlideOnMove, () {
    testWidgets('slides from where it was to where it moved', (tester) async {
      await pumpColumn(tester, withFirst: true);
      expect(shownTop(tester), 100);

      await pumpColumn(tester, withFirst: false);
      // The first frame still shows it where it was.
      expect(shownTop(tester), 100);
      // The slide's clock starts on the frame after the move.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      final midway = shownTop(tester);
      expect(midway, inExclusiveRange(0, 100));

      await tester.pumpAndSettle();
      expect(shownTop(tester), moreOrLessEquals(0, epsilon: 0.5));
    });

    testWidgets('taps land where it shows mid-slide, within its row', (
      tester,
    ) async {
      var taps = 0;
      Future<void> pumpRow({required bool withFirst}) => tester.pumpWidget(
        Directionality(
          textDirection: .ltr,
          child: Align(
            alignment: .topLeft,
            child: SizedBox(
              width: 400,
              height: 50,
              child: Row(
                children: [
                  if (withFirst) const SizedBox(width: 100),
                  SlideOnMove(
                    key: sliding,
                    child: GestureDetector(
                      onTap: () => taps++,
                      child: const SizedBox(width: 50, child: Text('Tile')),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await pumpRow(withFirst: true);
      await pumpRow(withFirst: false);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      // Right of where it was laid out, but where it shows.
      final shown = tester.getRect(find.text('Tile'));
      expect(shown.left, greaterThan(50));
      await tester.tapAt(Offset(shown.right - 1, shown.center.dy));
      expect(taps, 1);
    });

    testWidgets('scrolling moves nothing', (tester) async {
      await pumpColumn(tester, withFirst: true);

      await tester.drag(find.byType(ListView), const Offset(0, -40));
      await tester.pump();
      await tester.pump();

      final box = tester.renderObject<RenderSlideOnMove>(
        find.byType(SlideOnMove).last,
      );
      expect(box.translation, Offset.zero);
    });

    testWidgets('jumps when the platform asks for less motion', (tester) async {
      await pumpColumn(tester, withFirst: true, disableAnimations: true);
      await pumpColumn(tester, withFirst: false, disableAnimations: true);
      await tester.pump();

      expect(shownTop(tester), 0);
    });
  });
}
