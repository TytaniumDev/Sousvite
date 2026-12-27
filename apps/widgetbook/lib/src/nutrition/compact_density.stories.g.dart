// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'compact_density.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<CompactDensity, StoryArgs<CompactDensity>>;
typedef _Scenario = CompactDensityScenario;
typedef _Defaults = CompactDensityDefaults;
typedef _Story = CompactDensityStory;
typedef _Args = CompactDensityArgs;
final CompactDensityComponent =
    Component<CompactDensity, StoryArgs<CompactDensity>>(
      name: 'CompactDensity',
      path: 'nutrition',
      docComment:
          r'''Makes its subtree compact: the detailed nutrients table, the match
review list, and the read-only ingredient list (DESIGN_SYSTEM.md §6.2).

Applies `VisualDensity.compact` and the compact row height. Anything
tappable keeps its 48 dp hit area, because the tap target size is left
padded.''',
      stories: [$IngredientList..$generatedName = 'IngredientList'],
    );
typedef CompactDensityScenario = Scenario<CompactDensity, CompactDensityArgs>;
typedef CompactDensityDefaults = Defaults<CompactDensity, CompactDensityArgs>;

class CompactDensityStory extends Story<CompactDensity, CompactDensityArgs> {
  CompactDensityStory({
    super.name,
    super.designLink,
    SetupBuilder<CompactDensity, CompactDensityArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<CompactDensity, CompactDensityArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) =>
                 CompactDensity(child: args.child, key: args.key),
         setup: setup ?? defaults.setup!,
       );
}

class CompactDensityArgs extends StoryArgs<CompactDensity> {
  CompactDensityArgs({required Arg<Widget> child, Arg<Key?>? key})
    : this.childArg = $initArg('child', child, null)!,
      this.keyArg = $initArg('key', key, null);

  CompactDensityArgs.fixed({required Widget child, Key? key})
    : this.childArg = $initArg('child', Arg.fixed(child), null)!,
      this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<Widget> childArg;

  final Arg<Key?>? keyArg;

  Widget get child => childArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [childArg, keyArg];
}
