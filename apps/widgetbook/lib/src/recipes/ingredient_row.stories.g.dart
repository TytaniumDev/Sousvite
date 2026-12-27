// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'ingredient_row.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<IngredientRow, StoryArgs<IngredientRow>>;
typedef _Scenario = IngredientRowScenario;
typedef _Defaults = IngredientRowDefaults;
typedef _Story = IngredientRowStory;
typedef _Args = IngredientRowArgs;
final IngredientRowComponent =
    Component<IngredientRow, StoryArgs<IngredientRow>>(
      name: 'IngredientRow',
      path: 'recipes',
      docComment: r'''One ingredient line: amount column, name, and preparation note, with an
optional checkbox (DESIGN_SYSTEM.md §9.2).

Rows follow the theme's density, so wrapping a list in `CompactDensity`
makes its rows compact (§6.2). Without [onChanged] or [onTap] the row
is read-only and 40 dp tall, or 32 dp when compact. With [onChanged]
the whole row toggles [checked] and is 56 dp tall, or 48 dp when
compact. With [onTap] instead, the whole row is a button of that
height with no checkbox, such as one that opens the line's details.
The amount is a step larger than the name (`ingredientAmount`), so
amounts stand out when scanning the list. Cooking mode passes smaller
[style] and [amountStyle] so the step's checklist leaves room for the
step.

With [IngredientCheckStyle.checkOff] a checked line fades to
`on-surface-variant` and is struck through (§8.2); with
[IngredientCheckStyle.select] the checkbox alone shows the choice.

A range shows in the amount column, "2–3 cups", with [quantityMax]. A
[note] sits at the end of the row in the accent color, such as the prep
a line needs: "seed, slice".

A [guide] sits under the name, such as the `MeasuringGuide` cooking
mode shows for the amount.

With [onAmountTap] the amount itself is a button with a 48 dp hit area,
apart from the row's checkbox: tapping it can show the amount another
way, such as garlic cloves as teaspoons of jarred garlic. Its ink sits
[amountPadding] around the amount on every side. Every amount keeps
that space at its start, so tappable and plain amounts line up. Screen
readers offer it as a custom action named [amountTapLabel].''',
      stories: [
        $ReadOnly..$generatedName = 'ReadOnly',
        $WithCheckbox..$generatedName = 'WithCheckbox',
        $WithMeasuringGuide..$generatedName = 'WithMeasuringGuide',
        $WithTappableAmount..$generatedName = 'WithTappableAmount',
        $WithRangeAndNote..$generatedName = 'WithRangeAndNote',
      ],
    );
typedef IngredientRowScenario = Scenario<IngredientRow, IngredientRowArgs>;
typedef IngredientRowDefaults = Defaults<IngredientRow, IngredientRowArgs>;

class IngredientRowStory extends Story<IngredientRow, IngredientRowArgs> {
  IngredientRowStory({
    super.name,
    super.designLink,
    SetupBuilder<IngredientRow, IngredientRowArgs>? setup,
    super.modes,
    IngredientRowArgs? args,
    StoryWidgetBuilder<IngredientRow, IngredientRowArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? IngredientRowArgs(),
         builder:
             builder ??
             (context, args) => IngredientRow(
               name: args.name,
               quantity: args.quantity,
               unit: args.unit,
               quantityMax: args.quantityMax,
               unitMax: args.unitMax,
               amountSemanticsLabel: args.amountSemanticsLabel,
               preparation: args.preparation,
               note: args.note,
               checked: args.checked,
               onChanged: args.onChanged,
               onTap: args.onTap,
               checkStyle: args.checkStyle,
               guide: args.guide,
               onAmountTap: args.onAmountTap,
               amountTapLabel: args.amountTapLabel,
               style: args.style,
               amountStyle: args.amountStyle,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class IngredientRowArgs extends StoryArgs<IngredientRow> {
  IngredientRowArgs({
    Arg<String>? name,
    Arg<Quantity?>? quantity,
    Arg<String?>? unit,
    Arg<Quantity?>? quantityMax,
    Arg<String?>? unitMax,
    Arg<String?>? amountSemanticsLabel,
    Arg<String?>? preparation,
    Arg<String?>? note,
    Arg<bool>? checked,
    Arg<void Function(bool)?>? onChanged,
    Arg<void Function()?>? onTap,
    Arg<IngredientCheckStyle>? checkStyle,
    Arg<Widget?>? guide,
    Arg<void Function()?>? onAmountTap,
    Arg<String?>? amountTapLabel,
    Arg<TextStyle?>? style,
    Arg<TextStyle?>? amountStyle,
    Arg<Key?>? key,
  }) : this.nameArg = $initArg('name', name, StringArg(''))!,
       this.quantityArg = $initArg('quantity', quantity, null),
       this.unitArg = $initArg('unit', unit, NullableStringArg(null))!,
       this.quantityMaxArg = $initArg('quantityMax', quantityMax, null),
       this.unitMaxArg = $initArg('unitMax', unitMax, NullableStringArg(null))!,
       this.amountSemanticsLabelArg = $initArg(
         'amountSemanticsLabel',
         amountSemanticsLabel,
         NullableStringArg(null),
       )!,
       this.preparationArg = $initArg(
         'preparation',
         preparation,
         NullableStringArg(null),
       )!,
       this.noteArg = $initArg('note', note, NullableStringArg(null))!,
       this.checkedArg = $initArg('checked', checked, BoolArg(false))!,
       this.onChangedArg = $initArg('onChanged', onChanged, null),
       this.onTapArg = $initArg('onTap', onTap, null),
       this.checkStyleArg = $initArg(
         'checkStyle',
         checkStyle,
         EnumArg<IngredientCheckStyle>(
           .checkOff,
           values: IngredientCheckStyle.values,
         ),
       )!,
       this.guideArg = $initArg('guide', guide, null),
       this.onAmountTapArg = $initArg('onAmountTap', onAmountTap, null),
       this.amountTapLabelArg = $initArg(
         'amountTapLabel',
         amountTapLabel,
         NullableStringArg(null),
       )!,
       this.styleArg = $initArg('style', style, null),
       this.amountStyleArg = $initArg('amountStyle', amountStyle, null),
       this.keyArg = $initArg('key', key, null);

  IngredientRowArgs.fixed({
    String name = '',
    Quantity? quantity,
    String? unit = null,
    Quantity? quantityMax,
    String? unitMax = null,
    String? amountSemanticsLabel = null,
    String? preparation = null,
    String? note = null,
    bool checked = false,
    void Function(bool)? onChanged,
    void Function()? onTap,
    IngredientCheckStyle checkStyle = .checkOff,
    Widget? guide,
    void Function()? onAmountTap,
    String? amountTapLabel = null,
    TextStyle? style,
    TextStyle? amountStyle,
    Key? key,
  }) : this.nameArg = $initArg('name', Arg.fixed(name), null)!,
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
       this.quantityMaxArg = $initArg(
         'quantityMax',
         quantityMax == null ? null : Arg.fixed(quantityMax),
         null,
       ),
       this.unitMaxArg = $initArg(
         'unitMax',
         unitMax == null ? null : Arg.fixed(unitMax),
         null,
       ),
       this.amountSemanticsLabelArg = $initArg(
         'amountSemanticsLabel',
         amountSemanticsLabel == null ? null : Arg.fixed(amountSemanticsLabel),
         null,
       ),
       this.preparationArg = $initArg(
         'preparation',
         preparation == null ? null : Arg.fixed(preparation),
         null,
       ),
       this.noteArg = $initArg(
         'note',
         note == null ? null : Arg.fixed(note),
         null,
       ),
       this.checkedArg = $initArg('checked', Arg.fixed(checked), null)!,
       this.onChangedArg = $initArg(
         'onChanged',
         onChanged == null ? null : Arg.fixed(onChanged),
         null,
       ),
       this.onTapArg = $initArg(
         'onTap',
         onTap == null ? null : Arg.fixed(onTap),
         null,
       ),
       this.checkStyleArg = $initArg(
         'checkStyle',
         Arg.fixed(checkStyle),
         null,
       )!,
       this.guideArg = $initArg(
         'guide',
         guide == null ? null : Arg.fixed(guide),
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
       this.styleArg = $initArg(
         'style',
         style == null ? null : Arg.fixed(style),
         null,
       ),
       this.amountStyleArg = $initArg(
         'amountStyle',
         amountStyle == null ? null : Arg.fixed(amountStyle),
         null,
       ),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<String> nameArg;

  final Arg<Quantity?>? quantityArg;

  final Arg<String?>? unitArg;

  final Arg<Quantity?>? quantityMaxArg;

  final Arg<String?>? unitMaxArg;

  final Arg<String?>? amountSemanticsLabelArg;

  final Arg<String?>? preparationArg;

  final Arg<String?>? noteArg;

  final Arg<bool> checkedArg;

  final Arg<void Function(bool)?>? onChangedArg;

  final Arg<void Function()?>? onTapArg;

  final Arg<IngredientCheckStyle> checkStyleArg;

  final Arg<Widget?>? guideArg;

  final Arg<void Function()?>? onAmountTapArg;

  final Arg<String?>? amountTapLabelArg;

  final Arg<TextStyle?>? styleArg;

  final Arg<TextStyle?>? amountStyleArg;

  final Arg<Key?>? keyArg;

  String get name => nameArg.value;

  Quantity? get quantity => quantityArg?.value;

  String? get unit => unitArg?.value;

  Quantity? get quantityMax => quantityMaxArg?.value;

  String? get unitMax => unitMaxArg?.value;

  String? get amountSemanticsLabel => amountSemanticsLabelArg?.value;

  String? get preparation => preparationArg?.value;

  String? get note => noteArg?.value;

  bool get checked => checkedArg.value;

  void Function(bool)? get onChanged => onChangedArg?.value;

  void Function()? get onTap => onTapArg?.value;

  IngredientCheckStyle get checkStyle => checkStyleArg.value;

  Widget? get guide => guideArg?.value;

  void Function()? get onAmountTap => onAmountTapArg?.value;

  String? get amountTapLabel => amountTapLabelArg?.value;

  TextStyle? get style => styleArg?.value;

  TextStyle? get amountStyle => amountStyleArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    nameArg,
    quantityArg,
    unitArg,
    quantityMaxArg,
    unitMaxArg,
    amountSemanticsLabelArg,
    preparationArg,
    noteArg,
    checkedArg,
    onChangedArg,
    onTapArg,
    checkStyleArg,
    guideArg,
    onAmountTapArg,
    amountTapLabelArg,
    styleArg,
    amountStyleArg,
    keyArg,
  ];
}
