// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'share_badge.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<ShareBadge, StoryArgs<ShareBadge>>;
typedef _Scenario = ShareBadgeScenario;
typedef _Defaults = ShareBadgeDefaults;
typedef _Story = ShareBadgeStory;
typedef _Args = ShareBadgeArgs;
final ShareBadgeComponent = Component<ShareBadge, StoryArgs<ShareBadge>>(
  name: 'ShareBadge',
  path: 'status',
  docComment:
      r'''"Shared" or "Copy", so people know whether their edits reach others
(DESIGN_SYSTEM.md §9.2, §10.7).''',
  stories: [$Joint..$generatedName = 'Joint', $Copy..$generatedName = 'Copy'],
);
typedef ShareBadgeScenario = Scenario<ShareBadge, ShareBadgeArgs>;
typedef ShareBadgeDefaults = Defaults<ShareBadge, ShareBadgeArgs>;

class ShareBadgeStory extends Story<ShareBadge, ShareBadgeArgs> {
  ShareBadgeStory({
    super.name,
    super.designLink,
    SetupBuilder<ShareBadge, ShareBadgeArgs>? setup,
    super.modes,
    ShareBadgeArgs? args,
    StoryWidgetBuilder<ShareBadge, ShareBadgeArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? ShareBadgeArgs(),
         builder:
             builder ??
             (context, args) =>
                 ShareBadge(kind: args.kind, label: args.label, key: args.key),
         setup: setup ?? defaults.setup!,
       );
}

class ShareBadgeArgs extends StoryArgs<ShareBadge> {
  ShareBadgeArgs({
    Arg<ShareBadgeKind>? kind,
    Arg<String>? label,
    Arg<Key?>? key,
  }) : this.kindArg = $initArg(
         'kind',
         kind,
         EnumArg<ShareBadgeKind>(
           ShareBadgeKind.joint,
           values: ShareBadgeKind.values,
         ),
       )!,
       this.labelArg = $initArg('label', label, StringArg(''))!,
       this.keyArg = $initArg('key', key, null);

  ShareBadgeArgs.fixed({
    ShareBadgeKind kind = ShareBadgeKind.joint,
    String label = '',
    Key? key,
  }) : this.kindArg = $initArg('kind', Arg.fixed(kind), null)!,
       this.labelArg = $initArg('label', Arg.fixed(label), null)!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<ShareBadgeKind> kindArg;

  final Arg<String> labelArg;

  final Arg<Key?>? keyArg;

  ShareBadgeKind get kind => kindArg.value;

  String get label => labelArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [kindArg, labelArg, keyArg];
}
