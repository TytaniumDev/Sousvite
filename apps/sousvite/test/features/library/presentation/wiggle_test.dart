import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/library/presentation/wiggle.dart';

void main() {
  Future<void> pumpWiggle(
    WidgetTester tester, {
    required bool active,
    bool disableAnimations = false,
  }) => tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(disableAnimations: disableAnimations),
      child: Wiggle(active: active, phase: 0.2, child: const SizedBox()),
    ),
  );

  double angle(WidgetTester tester) {
    final transform = tester.widget<Transform>(find.byType(Transform));
    return transform.transform.getRotation().entry(1, 0);
  }

  group(Wiggle, () {
    testWidgets('rests upright until active', (tester) async {
      await pumpWiggle(tester, active: false);
      await tester.pump(Wiggle.swing ~/ 2);

      expect(angle(tester), moreOrLessEquals(0));
    });

    testWidgets('rocks both ways while active, then settles upright', (
      tester,
    ) async {
      await pumpWiggle(tester, active: true);
      final angles = <double>[];
      for (var i = 0; i < 12; i++) {
        await tester.pump(const Duration(milliseconds: 25));
        angles.add(angle(tester));
      }
      expect(angles.reduce((a, b) => a < b ? a : b), lessThan(-0.01));
      expect(angles.reduce((a, b) => a > b ? a : b), greaterThan(0.01));

      await pumpWiggle(tester, active: false);
      await tester.pumpAndSettle();
      expect(angle(tester), moreOrLessEquals(0));
    });

    testWidgets('stays still when the platform asks for less motion', (
      tester,
    ) async {
      await pumpWiggle(tester, active: true, disableAnimations: true);
      await tester.pump(Wiggle.swing);

      expect(angle(tester), moreOrLessEquals(0));
      expect(tester.hasRunningAnimations, isFalse);
    });
  });
}
