// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'sync_status_icon.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<SyncStatusIcon, StoryArgs<SyncStatusIcon>>;
typedef _Scenario = SyncStatusIconScenario;
typedef _Defaults = SyncStatusIconDefaults;
typedef _Story = SyncStatusIconStory;
typedef _Args = SyncStatusIconArgs;
final SyncStatusIconComponent =
    Component<SyncStatusIcon, StoryArgs<SyncStatusIcon>>(
      name: 'SyncStatusIcon',
      path: 'status',
      docComment: r'''Sync state as a small icon with a tooltip, for the library header and
settings (DESIGN_SYSTEM.md §9.2, §10.9).

Offline is not an error: it is shown in the same quiet color as synced.
Only [SyncIconStatus.error] uses the error color. While syncing, the
icon turns, unless the platform asks for reduced motion (§8.3).

With [onTap] it is a round button, such as one that asks the user to
sign in again; its ink keeps the icon centered with even padding.''',
      stories: [
        $Default..$generatedName = 'Default',
        $Tappable..$generatedName = 'Tappable',
      ],
    );
typedef SyncStatusIconScenario = Scenario<SyncStatusIcon, SyncStatusIconArgs>;
typedef SyncStatusIconDefaults = Defaults<SyncStatusIcon, SyncStatusIconArgs>;

class SyncStatusIconStory extends Story<SyncStatusIcon, SyncStatusIconArgs> {
  SyncStatusIconStory({
    super.name,
    super.designLink,
    SetupBuilder<SyncStatusIcon, SyncStatusIconArgs>? setup,
    super.modes,
    SyncStatusIconArgs? args,
    StoryWidgetBuilder<SyncStatusIcon, SyncStatusIconArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? SyncStatusIconArgs(),
         builder:
             builder ??
             (context, args) => SyncStatusIcon(
               status: args.status,
               label: args.label,
               onTap: args.onTap,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class SyncStatusIconArgs extends StoryArgs<SyncStatusIcon> {
  SyncStatusIconArgs({
    Arg<SyncIconStatus>? status,
    Arg<String>? label,
    Arg<void Function()?>? onTap,
    Arg<Key?>? key,
  }) : this.statusArg = $initArg(
         'status',
         status,
         EnumArg<SyncIconStatus>(
           SyncIconStatus.synced,
           values: SyncIconStatus.values,
         ),
       )!,
       this.labelArg = $initArg('label', label, StringArg(''))!,
       this.onTapArg = $initArg('onTap', onTap, null),
       this.keyArg = $initArg('key', key, null);

  SyncStatusIconArgs.fixed({
    SyncIconStatus status = SyncIconStatus.synced,
    String label = '',
    void Function()? onTap,
    Key? key,
  }) : this.statusArg = $initArg('status', Arg.fixed(status), null)!,
       this.labelArg = $initArg('label', Arg.fixed(label), null)!,
       this.onTapArg = $initArg(
         'onTap',
         onTap == null ? null : Arg.fixed(onTap),
         null,
       ),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<SyncIconStatus> statusArg;

  final Arg<String> labelArg;

  final Arg<void Function()?>? onTapArg;

  final Arg<Key?>? keyArg;

  SyncIconStatus get status => statusArg.value;

  String get label => labelArg.value;

  void Function()? get onTap => onTapArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [statusArg, labelArg, onTapArg, keyArg];
}
