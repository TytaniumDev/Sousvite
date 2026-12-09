import 'package:clock/clock.dart';
import 'package:design_system/design_system.dart';
import 'package:sousvite_widgetbook/src/helpers/interactive.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

final timerButtonComponent = WidgetbookComponent(
  name: 'TimerButton',
  useCases: [
    WidgetbookUseCase(
      name: 'Tap to start',
      builder: (context) => Preview(
        child: Interactive<DateTime?>(
          initialValue: null,
          builder: (context, startedAt, onChanged) => TimerButton(
            label: context.knobs.string(
              label: 'Label',
              initialValue: 'Start a timer for 10 s',
            ),
            caption: context.knobs.stringOrNull(
              label: 'Caption',
              initialValue: 'Step 2 · Cook until fragrant, about 10 s.',
            ),
            duration: context.knobs.duration(
              label: 'Duration',
              initialValue: const Duration(seconds: 10),
            ),
            doneLabel: context.knobs.string(
              label: 'Done label',
              initialValue: "Time's up",
            ),
            startedAt: startedAt,
            onStart: () => onChanged(clock.now()),
            onStop: () => onChanged(null),
          ),
        ),
      ),
    ),
    WidgetbookUseCase(
      name: 'Done',
      builder: (context) => Preview(
        child: TimerButton(
          label: 'Start a timer for 20 min',
          caption: 'Step 3 · Bake for 20 min.',
          duration: const Duration(minutes: 20),
          doneLabel: "Time's up",
          startedAt: DateTime(2000),
          onStart: () {},
          onStop: () {},
        ),
      ),
    ),
  ],
);
