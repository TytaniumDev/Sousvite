// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'experiment_badge.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<ExperimentBadge, StoryArgs<ExperimentBadge>>;
typedef _Scenario = ExperimentBadgeScenario;
typedef _Defaults = ExperimentBadgeDefaults;
typedef _Story = ExperimentBadgeStory;
typedef _Args = ExperimentBadgeArgs;
final ExperimentBadgeComponent =
    Component<ExperimentBadge, StoryArgs<ExperimentBadge>>(
      name: 'ExperimentBadge',
      path: 'status',
      docComment: r'''Marks an experiment, in terracotta (DESIGN_SYSTEM.md §9.2, §10.7).''',
      stories: [$Default..$generatedName = 'Default'],
    );
typedef ExperimentBadgeScenario =
    Scenario<ExperimentBadge, ExperimentBadgeArgs>;
typedef ExperimentBadgeDefaults =
    Defaults<ExperimentBadge, ExperimentBadgeArgs>;

class ExperimentBadgeStory extends Story<ExperimentBadge, ExperimentBadgeArgs> {
  ExperimentBadgeStory({
    super.name,
    super.designLink,
    SetupBuilder<ExperimentBadge, ExperimentBadgeArgs>? setup,
    super.modes,
    ExperimentBadgeArgs? args,
    StoryWidgetBuilder<ExperimentBadge, ExperimentBadgeArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? ExperimentBadgeArgs(),
         builder:
             builder ??
             (context, args) =>
                 ExperimentBadge(label: args.label, key: args.key),
         setup: setup ?? defaults.setup!,
       );
}

class ExperimentBadgeArgs extends StoryArgs<ExperimentBadge> {
  ExperimentBadgeArgs({Arg<String>? label, Arg<Key?>? key})
    : this.labelArg = $initArg('label', label, StringArg(''))!,
      this.keyArg = $initArg('key', key, null);

  ExperimentBadgeArgs.fixed({String label = '', Key? key})
    : this.labelArg = $initArg('label', Arg.fixed(label), null)!,
      this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<String> labelArg;

  final Arg<Key?>? keyArg;

  String get label => labelArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [labelArg, keyArg];
}
