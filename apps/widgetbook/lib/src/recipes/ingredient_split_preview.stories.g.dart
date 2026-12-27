// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'ingredient_split_preview.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component =
    Component<IngredientSplitPreview, StoryArgs<IngredientSplitPreview>>;
typedef _Scenario = IngredientSplitPreviewScenario;
typedef _Defaults = IngredientSplitPreviewDefaults;
typedef _Story = IngredientSplitPreviewStory;
typedef _Args = IngredientSplitPreviewArgs;
final IngredientSplitPreviewComponent =
    Component<IngredientSplitPreview, StoryArgs<IngredientSplitPreview>>(
      name: 'IngredientSplitPreview',
      path: 'recipes',
      docComment:
          r'''How a typed ingredient line was split: amount, ingredient, and
preparation as chips the user can tap to fix (DESIGN_SYSTEM.md §9.2,
§10.2).

Parts the parser did not find are left out. Words come from the caller
(already localized), since `design_system` has no strings of its own.''',
      stories: [$Default..$generatedName = 'Default'],
    );
typedef IngredientSplitPreviewScenario =
    Scenario<IngredientSplitPreview, IngredientSplitPreviewArgs>;
typedef IngredientSplitPreviewDefaults =
    Defaults<IngredientSplitPreview, IngredientSplitPreviewArgs>;

class IngredientSplitPreviewStory
    extends Story<IngredientSplitPreview, IngredientSplitPreviewArgs> {
  IngredientSplitPreviewStory({
    super.name,
    super.designLink,
    SetupBuilder<IngredientSplitPreview, IngredientSplitPreviewArgs>? setup,
    super.modes,
    IngredientSplitPreviewArgs? args,
    StoryWidgetBuilder<IngredientSplitPreview, IngredientSplitPreviewArgs>?
    builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? IngredientSplitPreviewArgs(),
         builder:
             builder ??
             (context, args) => IngredientSplitPreview(
               name: args.name,
               amountLabel: args.amountLabel,
               nameLabel: args.nameLabel,
               preparationLabel: args.preparationLabel,
               quantity: args.quantity,
               unit: args.unit,
               preparation: args.preparation,
               onEdit: args.onEdit,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class IngredientSplitPreviewArgs extends StoryArgs<IngredientSplitPreview> {
  IngredientSplitPreviewArgs({
    Arg<String>? name,
    Arg<String>? amountLabel,
    Arg<String>? nameLabel,
    Arg<String>? preparationLabel,
    Arg<Quantity?>? quantity,
    Arg<String?>? unit,
    Arg<String?>? preparation,
    Arg<void Function(IngredientPart)?>? onEdit,
    Arg<Key?>? key,
  }) : this.nameArg = $initArg('name', name, StringArg(''))!,
       this.amountLabelArg = $initArg(
         'amountLabel',
         amountLabel,
         StringArg(''),
       )!,
       this.nameLabelArg = $initArg('nameLabel', nameLabel, StringArg(''))!,
       this.preparationLabelArg = $initArg(
         'preparationLabel',
         preparationLabel,
         StringArg(''),
       )!,
       this.quantityArg = $initArg('quantity', quantity, null),
       this.unitArg = $initArg('unit', unit, NullableStringArg(null))!,
       this.preparationArg = $initArg(
         'preparation',
         preparation,
         NullableStringArg(null),
       )!,
       this.onEditArg = $initArg('onEdit', onEdit, null),
       this.keyArg = $initArg('key', key, null);

  IngredientSplitPreviewArgs.fixed({
    String name = '',
    String amountLabel = '',
    String nameLabel = '',
    String preparationLabel = '',
    Quantity? quantity,
    String? unit = null,
    String? preparation = null,
    void Function(IngredientPart)? onEdit,
    Key? key,
  }) : this.nameArg = $initArg('name', Arg.fixed(name), null)!,
       this.amountLabelArg = $initArg(
         'amountLabel',
         Arg.fixed(amountLabel),
         null,
       )!,
       this.nameLabelArg = $initArg('nameLabel', Arg.fixed(nameLabel), null)!,
       this.preparationLabelArg = $initArg(
         'preparationLabel',
         Arg.fixed(preparationLabel),
         null,
       )!,
       this.quantityArg = $initArg(
         'quantity',
         quantity == null ? null : Arg.fixed(quantity),
         null,
       ),
       this.unitArg = $initArg(
         'unit',
         unit == null ? null : Arg.fixed(unit),
         null,
       ),
       this.preparationArg = $initArg(
         'preparation',
         preparation == null ? null : Arg.fixed(preparation),
         null,
       ),
       this.onEditArg = $initArg(
         'onEdit',
         onEdit == null ? null : Arg.fixed(onEdit),
         null,
       ),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<String> nameArg;

  final Arg<String> amountLabelArg;

  final Arg<String> nameLabelArg;

  final Arg<String> preparationLabelArg;

  final Arg<Quantity?>? quantityArg;

  final Arg<String?>? unitArg;

  final Arg<String?>? preparationArg;

  final Arg<void Function(IngredientPart)?>? onEditArg;

  final Arg<Key?>? keyArg;

  String get name => nameArg.value;

  String get amountLabel => amountLabelArg.value;

  String get nameLabel => nameLabelArg.value;

  String get preparationLabel => preparationLabelArg.value;

  Quantity? get quantity => quantityArg?.value;

  String? get unit => unitArg?.value;

  String? get preparation => preparationArg?.value;

  void Function(IngredientPart)? get onEdit => onEditArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    nameArg,
    amountLabelArg,
    nameLabelArg,
    preparationLabelArg,
    quantityArg,
    unitArg,
    preparationArg,
    onEditArg,
    keyArg,
  ];
}
