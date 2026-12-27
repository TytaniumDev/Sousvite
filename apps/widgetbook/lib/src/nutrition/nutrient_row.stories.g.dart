// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'nutrient_row.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<NutrientRow, StoryArgs<NutrientRow>>;
typedef _Scenario = NutrientRowScenario;
typedef _Defaults = NutrientRowDefaults;
typedef _Story = NutrientRowStory;
typedef _Args = NutrientRowArgs;
final NutrientRowComponent = Component<NutrientRow, StoryArgs<NutrientRow>>(
  name: 'NutrientRow',
  path: 'nutrition',
  docComment:
      r'''One row in the detailed nutrients table: the nutrient on the left and
its value right-aligned in tabular figures (DESIGN_SYSTEM.md §10.5).

Follows the theme's density, so inside `CompactDensity` the rows are
40 dp tall.''',
  stories: [
    $Default..$generatedName = 'Default',
    $TableInCompactDensity..$generatedName = 'TableInCompactDensity',
  ],
);
typedef NutrientRowScenario = Scenario<NutrientRow, NutrientRowArgs>;
typedef NutrientRowDefaults = Defaults<NutrientRow, NutrientRowArgs>;

class NutrientRowStory extends Story<NutrientRow, NutrientRowArgs> {
  NutrientRowStory({
    super.name,
    super.designLink,
    SetupBuilder<NutrientRow, NutrientRowArgs>? setup,
    super.modes,
    NutrientRowArgs? args,
    StoryWidgetBuilder<NutrientRow, NutrientRowArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? NutrientRowArgs(),
         builder:
             builder ??
             (context, args) => NutrientRow(
               label: args.label,
               value: args.value,
               unit: args.unit,
               precision: args.precision,
               indent: args.indent,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class NutrientRowArgs extends StoryArgs<NutrientRow> {
  NutrientRowArgs({
    Arg<String>? label,
    Arg<double>? value,
    Arg<String>? unit,
    Arg<NutrientPrecision>? precision,
    Arg<int>? indent,
    Arg<Key?>? key,
  }) : this.labelArg = $initArg('label', label, StringArg(''))!,
       this.valueArg = $initArg('value', value, DoubleArg(0.0))!,
       this.unitArg = $initArg('unit', unit, StringArg(''))!,
       this.precisionArg = $initArg(
         'precision',
         precision,
         EnumArg<NutrientPrecision>(
           NutrientPrecision.grams,
           values: NutrientPrecision.values,
         ),
       )!,
       this.indentArg = $initArg('indent', indent, IntArg(0))!,
       this.keyArg = $initArg('key', key, null);

  NutrientRowArgs.fixed({
    String label = '',
    double value = 0.0,
    String unit = '',
    NutrientPrecision precision = NutrientPrecision.grams,
    int indent = 0,
    Key? key,
  }) : this.labelArg = $initArg('label', Arg.fixed(label), null)!,
       this.valueArg = $initArg('value', Arg.fixed(value), null)!,
       this.unitArg = $initArg('unit', Arg.fixed(unit), null)!,
       this.precisionArg = $initArg('precision', Arg.fixed(precision), null)!,
       this.indentArg = $initArg('indent', Arg.fixed(indent), null)!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<String> labelArg;

  final Arg<double> valueArg;

  final Arg<String> unitArg;

  final Arg<NutrientPrecision> precisionArg;

  final Arg<int> indentArg;

  final Arg<Key?>? keyArg;

  String get label => labelArg.value;

  double get value => valueArg.value;

  String get unit => unitArg.value;

  NutrientPrecision get precision => precisionArg.value;

  int get indent => indentArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    labelArg,
    valueArg,
    unitArg,
    precisionArg,
    indentArg,
    keyArg,
  ];
}
