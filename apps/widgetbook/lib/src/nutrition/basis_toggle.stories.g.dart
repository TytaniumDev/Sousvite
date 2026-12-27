// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'basis_toggle.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<BasisToggle, StoryArgs<BasisToggle>>;
typedef _Scenario = BasisToggleScenario;
typedef _Defaults = BasisToggleDefaults;
typedef _Story = BasisToggleStory;
typedef _Args = BasisToggleArgs;
final BasisToggleComponent = Component<BasisToggle, StoryArgs<BasisToggle>>(
  name: 'BasisToggle',
  path: 'nutrition',
  docComment: r'''Switches nutrition between per serving and per batch
(DESIGN_SYSTEM.md §9.2).''',
  stories: [$Default..$generatedName = 'Default'],
);
typedef BasisToggleScenario = Scenario<BasisToggle, BasisToggleArgs>;
typedef BasisToggleDefaults = Defaults<BasisToggle, BasisToggleArgs>;

class BasisToggleStory extends Story<BasisToggle, BasisToggleArgs> {
  BasisToggleStory({
    super.name,
    super.designLink,
    SetupBuilder<BasisToggle, BasisToggleArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<BasisToggle, BasisToggleArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => BasisToggle(
               basis: args.basis,
               onChanged: args.onChanged,
               perServingLabel: args.perServingLabel,
               batchLabel: args.batchLabel,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class BasisToggleArgs extends StoryArgs<BasisToggle> {
  BasisToggleArgs({
    Arg<NutritionBasis>? basis,
    required Arg<void Function(NutritionBasis)> onChanged,
    Arg<String>? perServingLabel,
    Arg<String>? batchLabel,
    Arg<Key?>? key,
  }) : this.basisArg = $initArg(
         'basis',
         basis,
         EnumArg<NutritionBasis>(
           NutritionBasis.perServing,
           values: NutritionBasis.values,
         ),
       )!,
       this.onChangedArg = $initArg('onChanged', onChanged, null)!,
       this.perServingLabelArg = $initArg(
         'perServingLabel',
         perServingLabel,
         StringArg(''),
       )!,
       this.batchLabelArg = $initArg('batchLabel', batchLabel, StringArg(''))!,
       this.keyArg = $initArg('key', key, null);

  BasisToggleArgs.fixed({
    NutritionBasis basis = NutritionBasis.perServing,
    required void Function(NutritionBasis) onChanged,
    String perServingLabel = '',
    String batchLabel = '',
    Key? key,
  }) : this.basisArg = $initArg('basis', Arg.fixed(basis), null)!,
       this.onChangedArg = $initArg('onChanged', Arg.fixed(onChanged), null)!,
       this.perServingLabelArg = $initArg(
         'perServingLabel',
         Arg.fixed(perServingLabel),
         null,
       )!,
       this.batchLabelArg = $initArg(
         'batchLabel',
         Arg.fixed(batchLabel),
         null,
       )!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<NutritionBasis> basisArg;

  final Arg<void Function(NutritionBasis)> onChangedArg;

  final Arg<String> perServingLabelArg;

  final Arg<String> batchLabelArg;

  final Arg<Key?>? keyArg;

  NutritionBasis get basis => basisArg.value;

  void Function(NutritionBasis) get onChanged => onChangedArg.value;

  String get perServingLabel => perServingLabelArg.value;

  String get batchLabel => batchLabelArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    basisArg,
    onChangedArg,
    perServingLabelArg,
    batchLabelArg,
    keyArg,
  ];
}
