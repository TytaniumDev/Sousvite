// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'serving_stepper.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<ServingStepper, StoryArgs<ServingStepper>>;
typedef _Scenario = ServingStepperScenario;
typedef _Defaults = ServingStepperDefaults;
typedef _Story = ServingStepperStory;
typedef _Args = ServingStepperArgs;
final ServingStepperComponent =
    Component<ServingStepper, StoryArgs<ServingStepper>>(
      name: 'ServingStepper',
      path: 'recipes',
      docComment: r'''− 4 servings +: changes how many servings a recipe makes
(DESIGN_SYSTEM.md §9.2).

Steps go to whole numbers, so 2 ½ steps down to 2 and up to 3. The
buttons turn off at [min] and [max].''',
      stories: [$Default..$generatedName = 'Default'],
    );
typedef ServingStepperScenario = Scenario<ServingStepper, ServingStepperArgs>;
typedef ServingStepperDefaults = Defaults<ServingStepper, ServingStepperArgs>;

class ServingStepperStory extends Story<ServingStepper, ServingStepperArgs> {
  ServingStepperStory({
    super.name,
    super.designLink,
    SetupBuilder<ServingStepper, ServingStepperArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<ServingStepper, ServingStepperArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => ServingStepper(
               servings: args.servings,
               unit: args.unit,
               onChanged: args.onChanged,
               decreaseLabel: args.decreaseLabel,
               increaseLabel: args.increaseLabel,
               min: args.min,
               max: args.max,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class ServingStepperArgs extends StoryArgs<ServingStepper> {
  ServingStepperArgs({
    required Arg<Quantity> servings,
    Arg<String>? unit,
    required Arg<void Function(Quantity)> onChanged,
    Arg<String>? decreaseLabel,
    Arg<String>? increaseLabel,
    Arg<Quantity>? min,
    Arg<Quantity?>? max,
    Arg<Key?>? key,
  }) : this.servingsArg = $initArg('servings', servings, null)!,
       this.unitArg = $initArg('unit', unit, StringArg(''))!,
       this.onChangedArg = $initArg('onChanged', onChanged, null)!,
       this.decreaseLabelArg = $initArg(
         'decreaseLabel',
         decreaseLabel,
         StringArg(''),
       )!,
       this.increaseLabelArg = $initArg(
         'increaseLabel',
         increaseLabel,
         StringArg(''),
       )!,
       this.minArg = $initArg('min', min, ConstArg(Quantity.one))!,
       this.maxArg = $initArg('max', max, null),
       this.keyArg = $initArg('key', key, null);

  ServingStepperArgs.fixed({
    required Quantity servings,
    String unit = '',
    required void Function(Quantity) onChanged,
    String decreaseLabel = '',
    String increaseLabel = '',
    Quantity min = Quantity.one,
    Quantity? max,
    Key? key,
  }) : this.servingsArg = $initArg('servings', Arg.fixed(servings), null)!,
       this.unitArg = $initArg('unit', Arg.fixed(unit), null)!,
       this.onChangedArg = $initArg('onChanged', Arg.fixed(onChanged), null)!,
       this.decreaseLabelArg = $initArg(
         'decreaseLabel',
         Arg.fixed(decreaseLabel),
         null,
       )!,
       this.increaseLabelArg = $initArg(
         'increaseLabel',
         Arg.fixed(increaseLabel),
         null,
       )!,
       this.minArg = $initArg('min', Arg.fixed(min), null)!,
       this.maxArg = $initArg('max', max == null ? null : Arg.fixed(max), null),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<Quantity> servingsArg;

  final Arg<String> unitArg;

  final Arg<void Function(Quantity)> onChangedArg;

  final Arg<String> decreaseLabelArg;

  final Arg<String> increaseLabelArg;

  final Arg<Quantity> minArg;

  final Arg<Quantity?>? maxArg;

  final Arg<Key?>? keyArg;

  Quantity get servings => servingsArg.value;

  String get unit => unitArg.value;

  void Function(Quantity) get onChanged => onChangedArg.value;

  String get decreaseLabel => decreaseLabelArg.value;

  String get increaseLabel => increaseLabelArg.value;

  Quantity get min => minArg.value;

  Quantity? get max => maxArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    servingsArg,
    unitArg,
    onChangedArg,
    decreaseLabelArg,
    increaseLabelArg,
    minArg,
    maxArg,
    keyArg,
  ];
}
