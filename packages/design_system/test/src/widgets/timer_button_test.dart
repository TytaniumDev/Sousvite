import 'package:clock/clock.dart';
import 'package:design_system/design_system.dart';
import 'package:design_system/src/widgets/timer_button.dart'
    show formatCountdown;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  const fiveMinutes = Duration(minutes: 5);

  TimerButton timer({
    DateTime? startedAt,
    VoidCallback? onStart,
    VoidCallback? onStop,
    String? caption = 'Step 2 · Simmer for 5 min.',
  }) => TimerButton(
    label: 'Start a timer for 5 min',
    caption: caption,
    duration: fiveMinutes,
    doneLabel: 'Done',
    startedAt: startedAt,
    onStart: onStart ?? () {},
    onStop: onStop,
  );

  group(TimerButton, () {
    testWidgets('starts when the idle button is tapped', (tester) async {
      var started = 0;
      await tester.pumpDesignSystem(timer(onStart: () => started++));

      expect(find.text('Start a timer for 5 min'), findsOneWidget);
      await tester.tap(find.byType(TimerButton));
      expect(started, 1);
    });

    testWidgets('counts down once a second, then shows done', (tester) async {
      final startedAt = clock.now();
      var stopped = 0;
      await tester.pumpDesignSystem(
        timer(startedAt: startedAt, onStop: () => stopped++),
      );
      expect(find.text('5:00'), findsOneWidget);

      await tester.pump(const Duration(seconds: 1));
      expect(find.text('4:59'), findsOneWidget);

      await tester.pump(const Duration(minutes: 4, seconds: 58));
      expect(find.text('0:01'), findsOneWidget);

      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Done'), findsOneWidget);
      await tester.pumpAndSettle();

      await tester.tap(find.byType(TimerButton));
      expect(stopped, 1);
    });

    testWidgets('picks up a timer that started earlier', (tester) async {
      await tester.pumpDesignSystem(
        timer(startedAt: clock.now().subtract(const Duration(minutes: 2))),
      );
      expect(find.text('3:00'), findsOneWidget);

      await tester.pumpDesignSystem(
        timer(startedAt: clock.now().subtract(const Duration(hours: 1))),
      );
      expect(find.text('Done'), findsOneWidget);
    });

    testWidgets('goes back to idle when the timer is cleared', (tester) async {
      await tester.pumpDesignSystem(timer(startedAt: clock.now()));
      expect(find.text('5:00'), findsOneWidget);

      await tester.pumpDesignSystem(timer());
      expect(find.text('Start a timer for 5 min'), findsOneWidget);
      await tester.pump(const Duration(seconds: 10));
      expect(find.text('Start a timer for 5 min'), findsOneWidget);
    });

    testWidgets('ticking never rebuilds the parent', (tester) async {
      var parentBuilds = 0;
      final startedAt = clock.now();
      await tester.pumpDesignSystem(
        Builder(
          builder: (context) {
            parentBuilds++;
            return timer(startedAt: startedAt);
          },
        ),
      );
      await tester.pump(const Duration(seconds: 30));

      expect(find.text('4:30'), findsOneWidget);
      expect(parentBuilds, 1);
    });

    testWidgets('does not pulse when motion is reduced', (tester) async {
      await tester.pumpDesignSystem(
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: timer(startedAt: clock.now()),
        ),
      );
      expect(
        find.descendant(
          of: find.byType(TimerButton),
          matching: find.byType(ScaleTransition),
        ),
        findsNothing,
      );
    });

    testWidgets('fills the width it is given, at least 64 dp tall', (
      tester,
    ) async {
      await tester.pumpDesignSystem(
        Center(child: SizedBox(width: 300, child: timer())),
      );
      final size = tester.getSize(find.byType(FilledButton));
      expect(size.width, 300);
      expect(size.height, greaterThanOrEqualTo(TimerButton.minHeight));
    });

    testWidgets('shows its caption in every state', (tester) async {
      await tester.pumpDesignSystem(timer());
      expect(find.text('Step 2 · Simmer for 5 min.'), findsOneWidget);

      await tester.pumpDesignSystem(timer(startedAt: clock.now()));
      expect(find.text('Step 2 · Simmer for 5 min.'), findsOneWidget);

      await tester.pumpDesignSystem(timer(startedAt: DateTime(2000)));
      expect(find.text('Step 2 · Simmer for 5 min.'), findsOneWidget);
    });

    test('formats countdowns, rounding up to the second', () {
      expect(formatCountdown(const Duration(seconds: 65)), '1:05');
      expect(formatCountdown(const Duration(milliseconds: 500)), '0:01');
      expect(
        formatCountdown(const Duration(hours: 1, minutes: 2, seconds: 3)),
        '1:02:03',
      );
    });

    testWidgets('meets the accessibility guidelines', (tester) async {
      await tester.expectMeetsGuidelines(timer());
      await tester.expectMeetsGuidelines(
        timer(startedAt: clock.now(), onStop: () {}),
      );
    });

    designSystemGoldenTest(
      'renders in every variant',
      fileName: 'timer_button',
      width: 360,
      pumpBeforeTest: (tester) => tester.pump(),
      scenarios: {
        'idle': timer(),
        'no caption': timer(caption: null),
        'long caption': timer(
          caption:
              'Step 12 · Cook, stirring occasionally, until the onion is '
              'golden on the edges and soft all the way through, 5 min.',
        ),
        // Scenarios are built when the test is declared, so read the clock
        // in a builder, inside the test's fake time. Starting half a second
        // into a second keeps the countdown at 4:30 however the frame lands.
        'running': Builder(
          builder: (context) => timer(
            startedAt: clock.now().subtract(
              const Duration(seconds: 30, milliseconds: 500),
            ),
            onStop: () {},
          ),
        ),
        'done': timer(startedAt: DateTime(2000), onStop: () {}),
      },
    );
  });
}
