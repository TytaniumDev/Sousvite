// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'measuring_guide.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<MeasuringGuide, StoryArgs<MeasuringGuide>>;
typedef _Scenario = MeasuringGuideScenario;
typedef _Defaults = MeasuringGuideDefaults;
typedef _Story = MeasuringGuideStory;
typedef _Args = MeasuringGuideArgs;
final MeasuringGuideComponent =
    Component<MeasuringGuide, StoryArgs<MeasuringGuide>>(
      name: 'MeasuringGuide',
      path: 'cooking',
      docComment:
          r'''Which measuring tools to use for an amount: `½ cup` + `¼ cup`
(DESIGN_SYSTEM.md §9.2, §10.3).

`packages/measuring` picks the fewest tools the user owns; this widget
shows its result. The tools wrap onto more lines when space runs out.''',
      stories: [
        $Default..$generatedName = 'Default',
        $Cooking..$generatedName = 'Cooking',
      ],
    );
typedef MeasuringGuideScenario = Scenario<MeasuringGuide, MeasuringGuideArgs>;
typedef MeasuringGuideDefaults = Defaults<MeasuringGuide, MeasuringGuideArgs>;

class MeasuringGuideStory extends Story<MeasuringGuide, MeasuringGuideArgs> {
  MeasuringGuideStory({
    super.name,
    super.designLink,
    SetupBuilder<MeasuringGuide, MeasuringGuideArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<MeasuringGuide, MeasuringGuideArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => MeasuringGuide(
               tools: args.tools,
               style: args.style,
               label: args.label,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class MeasuringGuideArgs extends StoryArgs<MeasuringGuide> {
  MeasuringGuideArgs({
    required Arg<List<({Quantity quantity, String unit})>> tools,
    Arg<TextStyle?>? style,
    Arg<String?>? label,
    Arg<Key?>? key,
  }) : this.toolsArg = $initArg('tools', tools, null)!,
       this.styleArg = $initArg('style', style, null),
       this.labelArg = $initArg('label', label, NullableStringArg(null))!,
       this.keyArg = $initArg('key', key, null);

  MeasuringGuideArgs.fixed({
    required List<({Quantity quantity, String unit})> tools,
    TextStyle? style,
    String? label = null,
    Key? key,
  }) : this.toolsArg = $initArg('tools', Arg.fixed(tools), null)!,
       this.styleArg = $initArg(
         'style',
         style == null ? null : Arg.fixed(style),
         null,
       ),
       this.labelArg = $initArg(
         'label',
         label == null ? null : Arg.fixed(label),
         null,
       ),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<List<({Quantity quantity, String unit})>> toolsArg;

  final Arg<TextStyle?>? styleArg;

  final Arg<String?>? labelArg;

  final Arg<Key?>? keyArg;

  List<({Quantity quantity, String unit})> get tools => toolsArg.value;

  TextStyle? get style => styleArg?.value;

  String? get label => labelArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [toolsArg, styleArg, labelArg, keyArg];
}
