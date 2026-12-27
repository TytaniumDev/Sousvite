// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'pro_badge.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<ProBadge, StoryArgs<ProBadge>>;
typedef _Scenario = ProBadgeScenario;
typedef _Defaults = ProBadgeDefaults;
typedef _Story = ProBadgeStory;
typedef _Args = ProBadgeArgs;
final ProBadgeComponent = Component<ProBadge, StoryArgs<ProBadge>>(
  name: 'ProBadge',
  path: 'status',
  docComment:
      r'''Marks a feature that needs Pro, where it's offered (DESIGN_SYSTEM.md
§9.2, §10.10).''',
  stories: [$Default..$generatedName = 'Default'],
);
typedef ProBadgeScenario = Scenario<ProBadge, ProBadgeArgs>;
typedef ProBadgeDefaults = Defaults<ProBadge, ProBadgeArgs>;

class ProBadgeStory extends Story<ProBadge, ProBadgeArgs> {
  ProBadgeStory({
    super.name,
    super.designLink,
    SetupBuilder<ProBadge, ProBadgeArgs>? setup,
    super.modes,
    ProBadgeArgs? args,
    StoryWidgetBuilder<ProBadge, ProBadgeArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? ProBadgeArgs(),
         builder:
             builder ??
             (context, args) => ProBadge(label: args.label, key: args.key),
         setup: setup ?? defaults.setup!,
       );
}

class ProBadgeArgs extends StoryArgs<ProBadge> {
  ProBadgeArgs({Arg<String>? label, Arg<Key?>? key})
    : this.labelArg = $initArg('label', label, StringArg(''))!,
      this.keyArg = $initArg('key', key, null);

  ProBadgeArgs.fixed({String label = '', Key? key})
    : this.labelArg = $initArg('label', Arg.fixed(label), null)!,
      this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<String> labelArg;

  final Arg<Key?>? keyArg;

  String get label => labelArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [labelArg, keyArg];
}
