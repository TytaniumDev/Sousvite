// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'amount_text.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<AmountText, StoryArgs<AmountText>>;
typedef _Scenario = AmountTextScenario;
typedef _Defaults = AmountTextDefaults;
typedef _Story = AmountTextStory;
typedef _Args = AmountTextArgs;
final AmountTextComponent = Component<AmountText, StoryArgs<AmountText>>(
  name: 'AmountText',
  path: 'cooking',
  docComment:
      r'''An amount written the way recipes write it, with fraction glyphs:
"1 ½ cups" (DESIGN_SYSTEM.md §5.4), or a range: "2–3 Tbsp".

The number comes from [quantity] through `QuantityFormat`. The unit word
is a user-facing string, so the app passes it already localized. Fraction
glyphs are drawn a little larger than the digits, so "¼" reads as well
as "1".''',
  stories: [
    $Default..$generatedName = 'Default',
    $Range..$generatedName = 'Range',
    $Cooking..$generatedName = 'Cooking',
  ],
);
typedef AmountTextScenario = Scenario<AmountText, AmountTextArgs>;
typedef AmountTextDefaults = Defaults<AmountText, AmountTextArgs>;

class AmountTextStory extends Story<AmountText, AmountTextArgs> {
  AmountTextStory({
    super.name,
    super.designLink,
    SetupBuilder<AmountText, AmountTextArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<AmountText, AmountTextArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => AmountText(
               quantity: args.quantity,
               unit: args.unit,
               quantityMax: args.quantityMax,
               unitMax: args.unitMax,
               semanticsLabel: args.semanticsLabel,
               style: args.style,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class AmountTextArgs extends StoryArgs<AmountText> {
  AmountTextArgs({
    required Arg<Quantity> quantity,
    Arg<String?>? unit,
    Arg<Quantity?>? quantityMax,
    Arg<String?>? unitMax,
    Arg<String?>? semanticsLabel,
    Arg<TextStyle?>? style,
    Arg<Key?>? key,
  }) : this.quantityArg = $initArg('quantity', quantity, null)!,
       this.unitArg = $initArg('unit', unit, NullableStringArg(null))!,
       this.quantityMaxArg = $initArg('quantityMax', quantityMax, null),
       this.unitMaxArg = $initArg('unitMax', unitMax, NullableStringArg(null))!,
       this.semanticsLabelArg = $initArg(
         'semanticsLabel',
         semanticsLabel,
         NullableStringArg(null),
       )!,
       this.styleArg = $initArg('style', style, null),
       this.keyArg = $initArg('key', key, null);

  AmountTextArgs.fixed({
    required Quantity quantity,
    String? unit = null,
    Quantity? quantityMax,
    String? unitMax = null,
    String? semanticsLabel = null,
    TextStyle? style,
    Key? key,
  }) : this.quantityArg = $initArg('quantity', Arg.fixed(quantity), null)!,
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
       this.semanticsLabelArg = $initArg(
         'semanticsLabel',
         semanticsLabel == null ? null : Arg.fixed(semanticsLabel),
         null,
       ),
       this.styleArg = $initArg(
         'style',
         style == null ? null : Arg.fixed(style),
         null,
       ),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<Quantity> quantityArg;

  final Arg<String?>? unitArg;

  final Arg<Quantity?>? quantityMaxArg;

  final Arg<String?>? unitMaxArg;

  final Arg<String?>? semanticsLabelArg;

  final Arg<TextStyle?>? styleArg;

  final Arg<Key?>? keyArg;

  Quantity get quantity => quantityArg.value;

  String? get unit => unitArg?.value;

  Quantity? get quantityMax => quantityMaxArg?.value;

  String? get unitMax => unitMaxArg?.value;

  String? get semanticsLabel => semanticsLabelArg?.value;

  TextStyle? get style => styleArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    quantityArg,
    unitArg,
    quantityMaxArg,
    unitMaxArg,
    semanticsLabelArg,
    styleArg,
    keyArg,
  ];
}
