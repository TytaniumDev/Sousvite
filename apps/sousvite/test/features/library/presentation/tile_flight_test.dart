import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/library/presentation/tile_flight.dart';

import '../../../helpers/helpers.dart';

void main() {
  const from = Rect.fromLTWH(0, 0, 100, 100);

  Future<BuildContext> pumpHost(
    WidgetTester tester, {
    bool disableAnimations = false,
  }) async {
    late BuildContext host;
    await tester.pumpApp(
      MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: Builder(
          builder: (context) {
            host = context;
            return const SizedBox();
          },
        ),
      ),
    );
    return host;
  }

  group('flyTile', () {
    testWidgets('flies to a target that moves, then lands and goes', (
      tester,
    ) async {
      final host = await pumpHost(tester);
      var target = const Offset(300, 300);
      var landed = false;
      final flight = flyTile(
        host,
        from: from,
        toCenter: () => target,
        endScale: 0.5,
        builder: (_, _) => const Text('Flying'),
      ).then((_) => landed = true);

      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      final midway = tester.getCenter(find.text('Flying'));
      expect(midway.dx, inExclusiveRange(50, 300));

      target = const Offset(400, 100);
      await tester.pumpAndSettle();
      await flight;
      expect(landed, isTrue);
      expect(find.text('Flying'), findsNothing);
    });

    testWidgets('lands at once when the platform asks for less motion', (
      tester,
    ) async {
      final host = await pumpHost(tester, disableAnimations: true);

      await flyTile(
        host,
        from: from,
        toCenter: () => Offset.zero,
        builder: (_, _) => const Text('Flying'),
      );
      await tester.pump();

      expect(find.text('Flying'), findsNothing);
    });

    testWidgets('a lifted tile is larger and raised', (tester) async {
      await tester.pumpApp(
        const LiftedTile(lift: 1, child: SizedBox(width: 100, height: 100)),
      );

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(LiftedTile),
          matching: find.byType(Material),
        ),
      );
      expect(material.elevation, LiftedTile.elevation);
      expect(
        tester
            .widget<Transform>(find.byType(Transform).last)
            .transform
            .getMaxScaleOnAxis(),
        1 + LiftedTile.grow,
      );
    });
  });
}
