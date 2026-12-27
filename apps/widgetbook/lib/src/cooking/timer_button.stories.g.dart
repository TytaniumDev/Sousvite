// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'timer_button.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<TimerButton, StoryArgs<TimerButton>>;
typedef _Scenario = TimerButtonScenario;
typedef _Defaults = TimerButtonDefaults;
typedef _Story = TimerButtonStory;
typedef _Args = TimerButtonArgs;
final TimerButtonComponent = Component<TimerButton, StoryArgs<TimerButton>>(
  name: 'TimerButton',
  path: 'cooking',
  docComment:
      r'''A time found in a step, as a full-width button you can't miss: tap to
start, then a large live countdown, then a pulse when it is done
(DESIGN_SYSTEM.md §9.2, §8.2).

It fills the width its parent gives it and is at least [minHeight]
tall. Idle and done it is filled in `tertiary`, the loudest the accent
gets; running it is `tertiary-container`, so a timer waiting to start
stands out from one already counting. A [caption] under the main line
says which timer it is, such as the step and sentence it comes from.

The feature owns whether a timer is running (so running timers survive
step changes) and passes [startedAt]. The countdown ticks inside this
widget, so a ticking clock never rebuilds its parent (ENGINEERING.md §5).
Sound and vibration when a timer ends are the feature's job.''',
  stories: [
    $TapToStart..$generatedName = 'TapToStart',
    $Done..$generatedName = 'Done',
  ],
);
typedef TimerButtonScenario = Scenario<TimerButton, TimerButtonArgs>;
typedef TimerButtonDefaults = Defaults<TimerButton, TimerButtonArgs>;

class TimerButtonStory extends Story<TimerButton, TimerButtonArgs> {
  TimerButtonStory({
    super.name,
    super.designLink,
    SetupBuilder<TimerButton, TimerButtonArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<TimerButton, TimerButtonArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => TimerButton(
               label: args.label,
               duration: args.duration,
               doneLabel: args.doneLabel,
               onStart: args.onStart,
               caption: args.caption,
               startedAt: args.startedAt,
               onStop: args.onStop,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class TimerButtonArgs extends StoryArgs<TimerButton> {
  TimerButtonArgs({
    Arg<String>? label,
    Arg<Duration>? duration,
    Arg<String>? doneLabel,
    required Arg<void Function()> onStart,
    Arg<String?>? caption,
    Arg<DateTime?>? startedAt,
    Arg<void Function()?>? onStop,
    Arg<Key?>? key,
  }) : this.labelArg = $initArg('label', label, StringArg(''))!,
       this.durationArg = $initArg(
         'duration',
         duration,
         DurationArg(Duration.zero),
       )!,
       this.doneLabelArg = $initArg('doneLabel', doneLabel, StringArg(''))!,
       this.onStartArg = $initArg('onStart', onStart, null)!,
       this.captionArg = $initArg('caption', caption, NullableStringArg(null))!,
       this.startedAtArg = $initArg(
         'startedAt',
         startedAt,
         NullableDateTimeArg(null),
       )!,
       this.onStopArg = $initArg('onStop', onStop, null),
       this.keyArg = $initArg('key', key, null);

  TimerButtonArgs.fixed({
    String label = '',
    Duration duration = Duration.zero,
    String doneLabel = '',
    required void Function() onStart,
    String? caption = null,
    DateTime? startedAt = null,
    void Function()? onStop,
    Key? key,
  }) : this.labelArg = $initArg('label', Arg.fixed(label), null)!,
       this.durationArg = $initArg('duration', Arg.fixed(duration), null)!,
       this.doneLabelArg = $initArg('doneLabel', Arg.fixed(doneLabel), null)!,
       this.onStartArg = $initArg('onStart', Arg.fixed(onStart), null)!,
       this.captionArg = $initArg(
         'caption',
         caption == null ? null : Arg.fixed(caption),
         null,
       ),
       this.startedAtArg = $initArg(
         'startedAt',
         startedAt == null ? null : Arg.fixed(startedAt),
         null,
       ),
       this.onStopArg = $initArg(
         'onStop',
         onStop == null ? null : Arg.fixed(onStop),
         null,
       ),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<String> labelArg;

  final Arg<Duration> durationArg;

  final Arg<String> doneLabelArg;

  final Arg<void Function()> onStartArg;

  final Arg<String?>? captionArg;

  final Arg<DateTime?>? startedAtArg;

  final Arg<void Function()?>? onStopArg;

  final Arg<Key?>? keyArg;

  String get label => labelArg.value;

  Duration get duration => durationArg.value;

  String get doneLabel => doneLabelArg.value;

  void Function() get onStart => onStartArg.value;

  String? get caption => captionArg?.value;

  DateTime? get startedAt => startedAtArg?.value;

  void Function()? get onStop => onStopArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    labelArg,
    durationArg,
    doneLabelArg,
    onStartArg,
    captionArg,
    startedAtArg,
    onStopArg,
    keyArg,
  ];
}
