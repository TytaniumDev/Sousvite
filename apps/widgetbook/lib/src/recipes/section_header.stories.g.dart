// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'section_header.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<SectionHeader, StoryArgs<SectionHeader>>;
typedef _Scenario = SectionHeaderScenario;
typedef _Defaults = SectionHeaderDefaults;
typedef _Story = SectionHeaderStory;
typedef _Args = SectionHeaderArgs;
final SectionHeaderComponent =
    Component<SectionHeader, StoryArgs<SectionHeader>>(
      name: 'SectionHeader',
      path: 'recipes',
      docComment: r'''A step section's name ("Prep") with its step count, and a drag handle
when sections can be reordered (DESIGN_SYSTEM.md §9.2, §10.2).''',
      stories: [
        $Default..$generatedName = 'Default',
        $Reorderable..$generatedName = 'Reorderable',
      ],
    );
typedef SectionHeaderScenario = Scenario<SectionHeader, SectionHeaderArgs>;
typedef SectionHeaderDefaults = Defaults<SectionHeader, SectionHeaderArgs>;

class SectionHeaderStory extends Story<SectionHeader, SectionHeaderArgs> {
  SectionHeaderStory({
    super.name,
    super.designLink,
    SetupBuilder<SectionHeader, SectionHeaderArgs>? setup,
    super.modes,
    SectionHeaderArgs? args,
    StoryWidgetBuilder<SectionHeader, SectionHeaderArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? SectionHeaderArgs(),
         builder:
             builder ??
             (context, args) => SectionHeader(
               title: args.title,
               countLabel: args.countLabel,
               reorderIndex: args.reorderIndex,
               reorderLabel: args.reorderLabel,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class SectionHeaderArgs extends StoryArgs<SectionHeader> {
  SectionHeaderArgs({
    Arg<String>? title,
    Arg<String?>? countLabel,
    Arg<int?>? reorderIndex,
    Arg<String?>? reorderLabel,
    Arg<Key?>? key,
  }) : this.titleArg = $initArg('title', title, StringArg(''))!,
       this.countLabelArg = $initArg(
         'countLabel',
         countLabel,
         NullableStringArg(null),
       )!,
       this.reorderIndexArg = $initArg(
         'reorderIndex',
         reorderIndex,
         NullableIntArg(null),
       )!,
       this.reorderLabelArg = $initArg(
         'reorderLabel',
         reorderLabel,
         NullableStringArg(null),
       )!,
       this.keyArg = $initArg('key', key, null);

  SectionHeaderArgs.fixed({
    String title = '',
    String? countLabel = null,
    int? reorderIndex = null,
    String? reorderLabel = null,
    Key? key,
  }) : this.titleArg = $initArg('title', Arg.fixed(title), null)!,
       this.countLabelArg = $initArg(
         'countLabel',
         countLabel == null ? null : Arg.fixed(countLabel),
         null,
       ),
       this.reorderIndexArg = $initArg(
         'reorderIndex',
         reorderIndex == null ? null : Arg.fixed(reorderIndex),
         null,
       ),
       this.reorderLabelArg = $initArg(
         'reorderLabel',
         reorderLabel == null ? null : Arg.fixed(reorderLabel),
         null,
       ),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<String> titleArg;

  final Arg<String?>? countLabelArg;

  final Arg<int?>? reorderIndexArg;

  final Arg<String?>? reorderLabelArg;

  final Arg<Key?>? keyArg;

  String get title => titleArg.value;

  String? get countLabel => countLabelArg?.value;

  int? get reorderIndex => reorderIndexArg?.value;

  String? get reorderLabel => reorderLabelArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    titleArg,
    countLabelArg,
    reorderIndexArg,
    reorderLabelArg,
    keyArg,
  ];
}
