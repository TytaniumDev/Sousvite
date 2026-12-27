// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'grocery_item_row.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<GroceryItemRow, StoryArgs<GroceryItemRow>>;
typedef _Scenario = GroceryItemRowScenario;
typedef _Defaults = GroceryItemRowDefaults;
typedef _Story = GroceryItemRowStory;
typedef _Args = GroceryItemRowArgs;
final GroceryItemRowComponent =
    Component<GroceryItemRow, StoryArgs<GroceryItemRow>>(
      name: 'GroceryItemRow',
      path: 'grocery',
      docComment: r'''One grocery list item: checkbox, name, combined amount, and the recipes
it came from (DESIGN_SYSTEM.md §9.2, §10.6).

The whole row toggles [checked]. It uses comfortable density, at least
56 dp tall. A checked item fades to `on-surface-variant` and is struck
through; the feature moves it into the Checked group.

With [onAmountTap] the amount is its own button with a 48 dp hit area,
apart from the row's tap, such as to show how much each recipe needs.
Its ink sits [amountPadding] around the amount, and every trailing
amount keeps that space at its sides, so tappable and plain amounts line
up. Screen readers offer it as a custom action named [amountTapLabel].''',
      stories: [$Default..$generatedName = 'Default'],
    );
typedef GroceryItemRowScenario = Scenario<GroceryItemRow, GroceryItemRowArgs>;
typedef GroceryItemRowDefaults = Defaults<GroceryItemRow, GroceryItemRowArgs>;

class GroceryItemRowStory extends Story<GroceryItemRow, GroceryItemRowArgs> {
  GroceryItemRowStory({
    super.name,
    super.designLink,
    SetupBuilder<GroceryItemRow, GroceryItemRowArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<GroceryItemRow, GroceryItemRowArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => GroceryItemRow(
               name: args.name,
               checked: args.checked,
               onChanged: args.onChanged,
               quantity: args.quantity,
               unit: args.unit,
               amountSemanticsLabel: args.amountSemanticsLabel,
               sourcesLabel: args.sourcesLabel,
               onAmountTap: args.onAmountTap,
               amountTapLabel: args.amountTapLabel,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class GroceryItemRowArgs extends StoryArgs<GroceryItemRow> {
  GroceryItemRowArgs({
    Arg<String>? name,
    Arg<bool>? checked,
    required Arg<void Function(bool)> onChanged,
    Arg<Quantity?>? quantity,
    Arg<String?>? unit,
    Arg<String?>? amountSemanticsLabel,
    Arg<String?>? sourcesLabel,
    Arg<void Function()?>? onAmountTap,
    Arg<String?>? amountTapLabel,
    Arg<Key?>? key,
  }) : this.nameArg = $initArg('name', name, StringArg(''))!,
       this.checkedArg = $initArg('checked', checked, BoolArg(false))!,
       this.onChangedArg = $initArg('onChanged', onChanged, null)!,
       this.quantityArg = $initArg('quantity', quantity, null),
       this.unitArg = $initArg('unit', unit, NullableStringArg(null))!,
       this.amountSemanticsLabelArg = $initArg(
         'amountSemanticsLabel',
         amountSemanticsLabel,
         NullableStringArg(null),
       )!,
       this.sourcesLabelArg = $initArg(
         'sourcesLabel',
         sourcesLabel,
         NullableStringArg(null),
       )!,
       this.onAmountTapArg = $initArg('onAmountTap', onAmountTap, null),
       this.amountTapLabelArg = $initArg(
         'amountTapLabel',
         amountTapLabel,
         NullableStringArg(null),
       )!,
       this.keyArg = $initArg('key', key, null);

  GroceryItemRowArgs.fixed({
    String name = '',
    bool checked = false,
    required void Function(bool) onChanged,
    Quantity? quantity,
    String? unit = null,
    String? amountSemanticsLabel = null,
    String? sourcesLabel = null,
    void Function()? onAmountTap,
    String? amountTapLabel = null,
    Key? key,
  }) : this.nameArg = $initArg('name', Arg.fixed(name), null)!,
       this.checkedArg = $initArg('checked', Arg.fixed(checked), null)!,
       this.onChangedArg = $initArg('onChanged', Arg.fixed(onChanged), null)!,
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
       this.amountSemanticsLabelArg = $initArg(
         'amountSemanticsLabel',
         amountSemanticsLabel == null ? null : Arg.fixed(amountSemanticsLabel),
         null,
       ),
       this.sourcesLabelArg = $initArg(
         'sourcesLabel',
         sourcesLabel == null ? null : Arg.fixed(sourcesLabel),
         null,
       ),
       this.onAmountTapArg = $initArg(
         'onAmountTap',
         onAmountTap == null ? null : Arg.fixed(onAmountTap),
         null,
       ),
       this.amountTapLabelArg = $initArg(
         'amountTapLabel',
         amountTapLabel == null ? null : Arg.fixed(amountTapLabel),
         null,
       ),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<String> nameArg;

  final Arg<bool> checkedArg;

  final Arg<void Function(bool)> onChangedArg;

  final Arg<Quantity?>? quantityArg;

  final Arg<String?>? unitArg;

  final Arg<String?>? amountSemanticsLabelArg;

  final Arg<String?>? sourcesLabelArg;

  final Arg<void Function()?>? onAmountTapArg;

  final Arg<String?>? amountTapLabelArg;

  final Arg<Key?>? keyArg;

  String get name => nameArg.value;

  bool get checked => checkedArg.value;

  void Function(bool) get onChanged => onChangedArg.value;

  Quantity? get quantity => quantityArg?.value;

  String? get unit => unitArg?.value;

  String? get amountSemanticsLabel => amountSemanticsLabelArg?.value;

  String? get sourcesLabel => sourcesLabelArg?.value;

  void Function()? get onAmountTap => onAmountTapArg?.value;

  String? get amountTapLabel => amountTapLabelArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    nameArg,
    checkedArg,
    onChangedArg,
    quantityArg,
    unitArg,
    amountSemanticsLabelArg,
    sourcesLabelArg,
    onAmountTapArg,
    amountTapLabelArg,
    keyArg,
  ];
}
