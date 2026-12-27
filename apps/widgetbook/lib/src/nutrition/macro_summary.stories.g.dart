// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'macro_summary.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<MacroSummary, StoryArgs<MacroSummary>>;
typedef _Scenario = MacroSummaryScenario;
typedef _Defaults = MacroSummaryDefaults;
typedef _Story = MacroSummaryStory;
typedef _Args = MacroSummaryArgs;
final MacroSummaryComponent = Component<MacroSummary, StoryArgs<MacroSummary>>(
  name: 'MacroSummary',
  path: 'nutrition',
  docComment:
      r'''Calories with protein, carbs, and fat in grams, and the macro bar
(DESIGN_SYSTEM.md §9.2, §10.5).

Always labeled with its basis ("Per serving (1 of 4)", "Whole batch"),
so a number is never read without knowing what it covers.''',
  stories: [$Default..$generatedName = 'Default'],
);
typedef MacroSummaryScenario = Scenario<MacroSummary, MacroSummaryArgs>;
typedef MacroSummaryDefaults = Defaults<MacroSummary, MacroSummaryArgs>;

class MacroSummaryStory extends Story<MacroSummary, MacroSummaryArgs> {
  MacroSummaryStory({
    super.name,
    super.designLink,
    SetupBuilder<MacroSummary, MacroSummaryArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<MacroSummary, MacroSummaryArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => MacroSummary(
               calories: args.calories,
               protein: args.protein,
               carbs: args.carbs,
               fat: args.fat,
               basisLabel: args.basisLabel,
               labels: args.labels,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class MacroSummaryArgs extends StoryArgs<MacroSummary> {
  MacroSummaryArgs({
    Arg<double>? calories,
    Arg<double>? protein,
    Arg<double>? carbs,
    Arg<double>? fat,
    Arg<String>? basisLabel,
    required Arg<MacroLabels> labels,
    Arg<Key?>? key,
  }) : this.caloriesArg = $initArg('calories', calories, DoubleArg(0.0))!,
       this.proteinArg = $initArg('protein', protein, DoubleArg(0.0))!,
       this.carbsArg = $initArg('carbs', carbs, DoubleArg(0.0))!,
       this.fatArg = $initArg('fat', fat, DoubleArg(0.0))!,
       this.basisLabelArg = $initArg('basisLabel', basisLabel, StringArg(''))!,
       this.labelsArg = $initArg('labels', labels, null)!,
       this.keyArg = $initArg('key', key, null);

  MacroSummaryArgs.fixed({
    double calories = 0.0,
    double protein = 0.0,
    double carbs = 0.0,
    double fat = 0.0,
    String basisLabel = '',
    required MacroLabels labels,
    Key? key,
  }) : this.caloriesArg = $initArg('calories', Arg.fixed(calories), null)!,
       this.proteinArg = $initArg('protein', Arg.fixed(protein), null)!,
       this.carbsArg = $initArg('carbs', Arg.fixed(carbs), null)!,
       this.fatArg = $initArg('fat', Arg.fixed(fat), null)!,
       this.basisLabelArg = $initArg(
         'basisLabel',
         Arg.fixed(basisLabel),
         null,
       )!,
       this.labelsArg = $initArg('labels', Arg.fixed(labels), null)!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<double> caloriesArg;

  final Arg<double> proteinArg;

  final Arg<double> carbsArg;

  final Arg<double> fatArg;

  final Arg<String> basisLabelArg;

  final Arg<MacroLabels> labelsArg;

  final Arg<Key?>? keyArg;

  double get calories => caloriesArg.value;

  double get protein => proteinArg.value;

  double get carbs => carbsArg.value;

  double get fat => fatArg.value;

  String get basisLabel => basisLabelArg.value;

  MacroLabels get labels => labelsArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    caloriesArg,
    proteinArg,
    carbsArg,
    fatArg,
    basisLabelArg,
    labelsArg,
    keyArg,
  ];
}
