// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'match_status_chip.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<MatchStatusChip, StoryArgs<MatchStatusChip>>;
typedef _Scenario = MatchStatusChipScenario;
typedef _Defaults = MatchStatusChipDefaults;
typedef _Story = MatchStatusChipStory;
typedef _Args = MatchStatusChipArgs;
final MatchStatusChipComponent =
    Component<MatchStatusChip, StoryArgs<MatchStatusChip>>(
      name: 'MatchStatusChip',
      path: 'nutrition',
      docComment: r'''Where an ingredient's nutrition came from, as an icon and a word on a
colored fill (DESIGN_SYSTEM.md §9.2).

It shows status and is not tappable; the row it sits in handles taps.
USDA and Open Food Facts are neutral, Edited is sage, and Not matched is
a warning, never an error (§4.4).''',
      stories: [
        $Default..$generatedName = 'Default',
        $AllStatuses..$generatedName = 'AllStatuses',
      ],
    );
typedef MatchStatusChipScenario =
    Scenario<MatchStatusChip, MatchStatusChipArgs>;
typedef MatchStatusChipDefaults =
    Defaults<MatchStatusChip, MatchStatusChipArgs>;

class MatchStatusChipStory extends Story<MatchStatusChip, MatchStatusChipArgs> {
  MatchStatusChipStory({
    super.name,
    super.designLink,
    SetupBuilder<MatchStatusChip, MatchStatusChipArgs>? setup,
    super.modes,
    MatchStatusChipArgs? args,
    StoryWidgetBuilder<MatchStatusChip, MatchStatusChipArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? MatchStatusChipArgs(),
         builder:
             builder ??
             (context, args) => MatchStatusChip(
               status: args.status,
               label: args.label,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class MatchStatusChipArgs extends StoryArgs<MatchStatusChip> {
  MatchStatusChipArgs({
    Arg<MatchStatus>? status,
    Arg<String>? label,
    Arg<Key?>? key,
  }) : this.statusArg = $initArg(
         'status',
         status,
         EnumArg<MatchStatus>(MatchStatus.usda, values: MatchStatus.values),
       )!,
       this.labelArg = $initArg('label', label, StringArg(''))!,
       this.keyArg = $initArg('key', key, null);

  MatchStatusChipArgs.fixed({
    MatchStatus status = MatchStatus.usda,
    String label = '',
    Key? key,
  }) : this.statusArg = $initArg('status', Arg.fixed(status), null)!,
       this.labelArg = $initArg('label', Arg.fixed(label), null)!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<MatchStatus> statusArg;

  final Arg<String> labelArg;

  final Arg<Key?>? keyArg;

  MatchStatus get status => statusArg.value;

  String get label => labelArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [statusArg, labelArg, keyArg];
}
