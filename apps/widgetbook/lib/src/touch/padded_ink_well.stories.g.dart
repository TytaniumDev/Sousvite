// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'padded_ink_well.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<PaddedInkWell, StoryArgs<PaddedInkWell>>;
typedef _Scenario = PaddedInkWellScenario;
typedef _Defaults = PaddedInkWellDefaults;
typedef _Story = PaddedInkWellStory;
typedef _Args = PaddedInkWellArgs;
final PaddedInkWellComponent =
    Component<PaddedInkWell, StoryArgs<PaddedInkWell>>(
      name: 'PaddedInkWell',
      path: 'touch',
      docComment: r'''A tappable surface whose ink sits around its content with even padding
(DESIGN_SYSTEM.md §6.5): the ink fills the surface, then the padding,
then [child].

The padding is the same on both sides of each axis and at least
[minPadding], so the highlight on hover, focus, and press never hugs
the content on one side. Every ripple in the app goes through this
widget; the `padded_ink_wells` lint flags a bare `InkWell` or
`InkResponse`.

A surface smaller than a 48 dp tap target takes 48 by 48 dp of layout
and takes taps across all of it, the way Material's buttons do, without
growing the ink. [tapTargetAlignment] places the ink in that box:
`centerStart` keeps it at the start, so it lines up with plain text
above and below, such as an amount at the start of its column. A screen
reader's bounds follow the ink, so a surface a screen reader taps on its
own keeps its ink at least 48 dp.''',
      stories: [$Default..$generatedName = 'Default'],
    );
typedef PaddedInkWellScenario = Scenario<PaddedInkWell, PaddedInkWellArgs>;
typedef PaddedInkWellDefaults = Defaults<PaddedInkWell, PaddedInkWellArgs>;

class PaddedInkWellStory extends Story<PaddedInkWell, PaddedInkWellArgs> {
  PaddedInkWellStory({
    super.name,
    super.designLink,
    SetupBuilder<PaddedInkWell, PaddedInkWellArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<PaddedInkWell, PaddedInkWellArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => PaddedInkWell(
               onTap: args.onTap,
               child: args.child,
               horizontal: args.horizontal,
               vertical: args.vertical,
               borderRadius: args.borderRadius,
               customBorder: args.customBorder,
               tapTargetAlignment: args.tapTargetAlignment,
               excludeFromSemantics: args.excludeFromSemantics,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class PaddedInkWellArgs extends StoryArgs<PaddedInkWell> {
  PaddedInkWellArgs({
    Arg<void Function()?>? onTap,
    required Arg<Widget> child,
    Arg<double>? horizontal,
    Arg<double>? vertical,
    Arg<BorderRadius?>? borderRadius,
    Arg<ShapeBorder?>? customBorder,
    Arg<AlignmentGeometry>? tapTargetAlignment,
    Arg<bool>? excludeFromSemantics,
    Arg<Key?>? key,
  }) : this.onTapArg = $initArg('onTap', onTap, null),
       this.childArg = $initArg('child', child, null)!,
       this.horizontalArg = $initArg(
         'horizontal',
         horizontal,
         DoubleArg(AppSpacing.space1),
       )!,
       this.verticalArg = $initArg(
         'vertical',
         vertical,
         DoubleArg(AppSpacing.space1),
       )!,
       this.borderRadiusArg = $initArg('borderRadius', borderRadius, null),
       this.customBorderArg = $initArg('customBorder', customBorder, null),
       this.tapTargetAlignmentArg = $initArg(
         'tapTargetAlignment',
         tapTargetAlignment,
         ConstArg(Alignment.center),
       )!,
       this.excludeFromSemanticsArg = $initArg(
         'excludeFromSemantics',
         excludeFromSemantics,
         BoolArg(false),
       )!,
       this.keyArg = $initArg('key', key, null);

  PaddedInkWellArgs.fixed({
    void Function()? onTap,
    required Widget child,
    double horizontal = AppSpacing.space1,
    double vertical = AppSpacing.space1,
    BorderRadius? borderRadius,
    ShapeBorder? customBorder,
    AlignmentGeometry tapTargetAlignment = Alignment.center,
    bool excludeFromSemantics = false,
    Key? key,
  }) : this.onTapArg = $initArg(
         'onTap',
         onTap == null ? null : Arg.fixed(onTap),
         null,
       ),
       this.childArg = $initArg('child', Arg.fixed(child), null)!,
       this.horizontalArg = $initArg(
         'horizontal',
         Arg.fixed(horizontal),
         null,
       )!,
       this.verticalArg = $initArg('vertical', Arg.fixed(vertical), null)!,
       this.borderRadiusArg = $initArg(
         'borderRadius',
         borderRadius == null ? null : Arg.fixed(borderRadius),
         null,
       ),
       this.customBorderArg = $initArg(
         'customBorder',
         customBorder == null ? null : Arg.fixed(customBorder),
         null,
       ),
       this.tapTargetAlignmentArg = $initArg(
         'tapTargetAlignment',
         Arg.fixed(tapTargetAlignment),
         null,
       )!,
       this.excludeFromSemanticsArg = $initArg(
         'excludeFromSemantics',
         Arg.fixed(excludeFromSemantics),
         null,
       )!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<void Function()?>? onTapArg;

  final Arg<Widget> childArg;

  final Arg<double> horizontalArg;

  final Arg<double> verticalArg;

  final Arg<BorderRadius?>? borderRadiusArg;

  final Arg<ShapeBorder?>? customBorderArg;

  final Arg<AlignmentGeometry> tapTargetAlignmentArg;

  final Arg<bool> excludeFromSemanticsArg;

  final Arg<Key?>? keyArg;

  void Function()? get onTap => onTapArg?.value;

  Widget get child => childArg.value;

  double get horizontal => horizontalArg.value;

  double get vertical => verticalArg.value;

  BorderRadius? get borderRadius => borderRadiusArg?.value;

  ShapeBorder? get customBorder => customBorderArg?.value;

  AlignmentGeometry get tapTargetAlignment => tapTargetAlignmentArg.value;

  bool get excludeFromSemantics => excludeFromSemanticsArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    onTapArg,
    childArg,
    horizontalArg,
    verticalArg,
    borderRadiusArg,
    customBorderArg,
    tapTargetAlignmentArg,
    excludeFromSemanticsArg,
    keyArg,
  ];
}
