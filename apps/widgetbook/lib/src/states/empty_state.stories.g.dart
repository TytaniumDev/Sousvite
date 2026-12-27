// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'empty_state.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<EmptyState, StoryArgs<EmptyState>>;
typedef _Scenario = EmptyStateScenario;
typedef _Defaults = EmptyStateDefaults;
typedef _Story = EmptyStateStory;
typedef _Args = EmptyStateArgs;
final EmptyStateComponent = Component<EmptyState, StoryArgs<EmptyState>>(
  name: 'EmptyState',
  path: 'states',
  docComment: r'''What an empty space is for, and the one action that fills it
(DESIGN_SYSTEM.md §9.2, §10.8).''',
  stories: [
    $Default..$generatedName = 'Default',
    $WithoutAction..$generatedName = 'WithoutAction',
  ],
);
typedef EmptyStateScenario = Scenario<EmptyState, EmptyStateArgs>;
typedef EmptyStateDefaults = Defaults<EmptyState, EmptyStateArgs>;

class EmptyStateStory extends Story<EmptyState, EmptyStateArgs> {
  EmptyStateStory({
    super.name,
    super.designLink,
    SetupBuilder<EmptyState, EmptyStateArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<EmptyState, EmptyStateArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => EmptyState(
               icon: args.icon,
               title: args.title,
               message: args.message,
               action: args.action,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class EmptyStateArgs extends StoryArgs<EmptyState> {
  EmptyStateArgs({
    required Arg<IconData> icon,
    Arg<String>? title,
    Arg<String>? message,
    Arg<Widget?>? action,
    Arg<Key?>? key,
  }) : this.iconArg = $initArg('icon', icon, null)!,
       this.titleArg = $initArg('title', title, StringArg(''))!,
       this.messageArg = $initArg('message', message, StringArg(''))!,
       this.actionArg = $initArg('action', action, null),
       this.keyArg = $initArg('key', key, null);

  EmptyStateArgs.fixed({
    required IconData icon,
    String title = '',
    String message = '',
    Widget? action,
    Key? key,
  }) : this.iconArg = $initArg('icon', Arg.fixed(icon), null)!,
       this.titleArg = $initArg('title', Arg.fixed(title), null)!,
       this.messageArg = $initArg('message', Arg.fixed(message), null)!,
       this.actionArg = $initArg(
         'action',
         action == null ? null : Arg.fixed(action),
         null,
       ),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<IconData> iconArg;

  final Arg<String> titleArg;

  final Arg<String> messageArg;

  final Arg<Widget?>? actionArg;

  final Arg<Key?>? keyArg;

  IconData get icon => iconArg.value;

  String get title => titleArg.value;

  String get message => messageArg.value;

  Widget? get action => actionArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [iconArg, titleArg, messageArg, actionArg, keyArg];
}
