import 'package:clock/clock.dart';
import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

part 'timer_button.stories.g.dart';

const meta = Meta(TimerButton.new);

const TimerButtonDefaults defaults = _Defaults(setup: Preview.phone);

/// Tap the button to start the timer, and again to stop it.
final $TapToStart = _Story(
  name: 'Tap to start',
  args: _Args(
    label: StringArg('Start a timer for 10 s'),
    caption: NullableStringArg('Step 2 · Cook until fragrant, about 10 s.'),
    duration: DurationArg(const Duration(seconds: 10)),
    doneLabel: StringArg("Time's up"),
    onStart: Arg.fixed(() {}),
  ),
  builder: (context, args) => TimerButton(
    label: args.label,
    caption: args.caption,
    duration: args.duration,
    doneLabel: args.doneLabel,
    startedAt: args.startedAt,
    onStart: () => args.startedAtArg?.update(context, clock.now()),
    onStop: () => args.startedAtArg?.update(context, null),
  ),
);

final $Done = _Story(
  args: _Args.fixed(
    label: 'Start a timer for 20 min',
    caption: 'Step 3 · Bake for 20 min.',
    duration: const Duration(minutes: 20),
    doneLabel: "Time's up",
    startedAt: DateTime(2000),
    onStart: () {},
    onStop: () {},
  ),
);
