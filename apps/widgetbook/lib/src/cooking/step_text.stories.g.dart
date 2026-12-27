// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'step_text.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<StepText, StoryArgs<StepText>>;
typedef _Scenario = StepTextScenario;
typedef _Defaults = StepTextDefaults;
typedef _Story = StepTextStory;
typedef _Args = StepTextArgs;
final StepTextComponent = Component<StepText, StoryArgs<StepText>>(
  name: 'StepText',
  path: 'cooking',
  docComment: r'''A step's text with its amounts bold and in `primary`
(DESIGN_SYSTEM.md §9.2).

In the editor, set [highlightAmounts] so each placed amount sits on a
`primary-container` highlight and is easy to spot and correct. Cooking
mode leaves it off and passes the cooking styles.''',
  stories: [
    $Default..$generatedName = 'Default',
    $Editor..$generatedName = 'Editor',
    $Cooking..$generatedName = 'Cooking',
  ],
);
typedef StepTextScenario = Scenario<StepText, StepTextArgs>;
typedef StepTextDefaults = Defaults<StepText, StepTextArgs>;

class StepTextStory extends Story<StepText, StepTextArgs> {
  StepTextStory({
    super.name,
    super.designLink,
    SetupBuilder<StepText, StepTextArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<StepText, StepTextArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => StepText(
               segments: args.segments,
               style: args.style,
               amountStyle: args.amountStyle,
               highlightAmounts: args.highlightAmounts,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class StepTextArgs extends StoryArgs<StepText> {
  StepTextArgs({
    required Arg<List<StepSegment>> segments,
    Arg<TextStyle?>? style,
    Arg<TextStyle?>? amountStyle,
    Arg<bool>? highlightAmounts,
    Arg<Key?>? key,
  }) : this.segmentsArg = $initArg('segments', segments, null)!,
       this.styleArg = $initArg('style', style, null),
       this.amountStyleArg = $initArg('amountStyle', amountStyle, null),
       this.highlightAmountsArg = $initArg(
         'highlightAmounts',
         highlightAmounts,
         BoolArg(false),
       )!,
       this.keyArg = $initArg('key', key, null);

  StepTextArgs.fixed({
    required List<StepSegment> segments,
    TextStyle? style,
    TextStyle? amountStyle,
    bool highlightAmounts = false,
    Key? key,
  }) : this.segmentsArg = $initArg('segments', Arg.fixed(segments), null)!,
       this.styleArg = $initArg(
         'style',
         style == null ? null : Arg.fixed(style),
         null,
       ),
       this.amountStyleArg = $initArg(
         'amountStyle',
         amountStyle == null ? null : Arg.fixed(amountStyle),
         null,
       ),
       this.highlightAmountsArg = $initArg(
         'highlightAmounts',
         Arg.fixed(highlightAmounts),
         null,
       )!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<List<StepSegment>> segmentsArg;

  final Arg<TextStyle?>? styleArg;

  final Arg<TextStyle?>? amountStyleArg;

  final Arg<bool> highlightAmountsArg;

  final Arg<Key?>? keyArg;

  List<StepSegment> get segments => segmentsArg.value;

  TextStyle? get style => styleArg?.value;

  TextStyle? get amountStyle => amountStyleArg?.value;

  bool get highlightAmounts => highlightAmountsArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    segmentsArg,
    styleArg,
    amountStyleArg,
    highlightAmountsArg,
    keyArg,
  ];
}
