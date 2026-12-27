// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'macro_bar.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<MacroBar, StoryArgs<MacroBar>>;
typedef _Scenario = MacroBarScenario;
typedef _Defaults = MacroBarDefaults;
typedef _Story = MacroBarStory;
typedef _Args = MacroBarArgs;
final MacroBarComponent = Component<MacroBar, StoryArgs<MacroBar>>(
  name: 'MacroBar',
  path: 'nutrition',
  docComment: r'''A horizontal bar of protein, carbs, and fat by their share of calories,
with small gaps between segments (DESIGN_SYSTEM.md §9.2).

It is always labeled nearby, by `MacroSummary` or a legend, so it is
hidden from screen readers. The gaps keep the segments apart without
relying on hue alone.''',
  stories: [$Default..$generatedName = 'Default'],
);
typedef MacroBarScenario = Scenario<MacroBar, MacroBarArgs>;
typedef MacroBarDefaults = Defaults<MacroBar, MacroBarArgs>;

class MacroBarStory extends Story<MacroBar, MacroBarArgs> {
  MacroBarStory({
    super.name,
    super.designLink,
    SetupBuilder<MacroBar, MacroBarArgs>? setup,
    super.modes,
    MacroBarArgs? args,
    StoryWidgetBuilder<MacroBar, MacroBarArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? MacroBarArgs(),
         builder:
             builder ??
             (context, args) => MacroBar(
               protein: args.protein,
               carbs: args.carbs,
               fat: args.fat,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class MacroBarArgs extends StoryArgs<MacroBar> {
  MacroBarArgs({
    Arg<double>? protein,
    Arg<double>? carbs,
    Arg<double>? fat,
    Arg<Key?>? key,
  }) : this.proteinArg = $initArg('protein', protein, DoubleArg(0.0))!,
       this.carbsArg = $initArg('carbs', carbs, DoubleArg(0.0))!,
       this.fatArg = $initArg('fat', fat, DoubleArg(0.0))!,
       this.keyArg = $initArg('key', key, null);

  MacroBarArgs.fixed({
    double protein = 0.0,
    double carbs = 0.0,
    double fat = 0.0,
    Key? key,
  }) : this.proteinArg = $initArg('protein', Arg.fixed(protein), null)!,
       this.carbsArg = $initArg('carbs', Arg.fixed(carbs), null)!,
       this.fatArg = $initArg('fat', Arg.fixed(fat), null)!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<double> proteinArg;

  final Arg<double> carbsArg;

  final Arg<double> fatArg;

  final Arg<Key?>? keyArg;

  double get protein => proteinArg.value;

  double get carbs => carbsArg.value;

  double get fat => fatArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [proteinArg, carbsArg, fatArg, keyArg];
}
