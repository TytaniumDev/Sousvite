// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'pane_layout.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<PaneLayout, StoryArgs<PaneLayout>>;
typedef _Scenario = PaneLayoutScenario;
typedef _Defaults = PaneLayoutDefaults;
typedef _Story = PaneLayoutStory;
typedef _Args = PaneLayoutArgs;
final PaneLayoutComponent = Component<PaneLayout, StoryArgs<PaneLayout>>(
  name: 'PaneLayout',
  path: 'layout',
  docComment:
      r'''Material's supporting pane layout (DESIGN_SYSTEM.md §6.3): a flexible
main pane beside a fixed [sideWidth] side pane, when there's room for
both. Otherwise one centered column, like `ReadingColumn`.

Decides from the space it gets, not the window, so it works anywhere,
such as beside a navigation rail.

Each builder gets insets for its scroll view's `padding`, as with
`ReadingColumn`. The panes stay together in the middle of the space,
and each scroll view fills its pane out to the edge, so it scrolls from
anywhere and its scrollbar stays at the edge. Each pane scrolls on its
own; in a `PageScaffold`, only the main pane slides the app bar away, as
the side pane gets no primary scroll controller.

```dart
PaneLayout(
  sideAt: .start,
  side: (context, insets) => ListView(padding: insets, children: [...]),
  main: (context, insets) => ListView(padding: insets, children: [...]),
  onePane: (context, insets) => ListView(padding: insets, children: [...]),
)
```''',
  stories: [$SupportingPane..$generatedName = 'SupportingPane'],
);
typedef PaneLayoutScenario = Scenario<PaneLayout, PaneLayoutArgs>;
typedef PaneLayoutDefaults = Defaults<PaneLayout, PaneLayoutArgs>;

class PaneLayoutStory extends Story<PaneLayout, PaneLayoutArgs> {
  PaneLayoutStory({
    super.name,
    super.designLink,
    super.setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<PaneLayout, PaneLayoutArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => PaneLayout(
               main: args.main,
               side: args.side,
               onePane: args.onePane,
               sideAt: args.sideAt,
               mainMaxWidth: args.mainMaxWidth,
               key: args.key,
             ),
       );
}

class PaneLayoutArgs extends StoryArgs<PaneLayout> {
  PaneLayoutArgs({
    required Arg<Widget Function(BuildContext, EdgeInsets)> main,
    required Arg<Widget Function(BuildContext, EdgeInsets)> side,
    required Arg<Widget Function(BuildContext, EdgeInsets)> onePane,
    Arg<PaneSide>? sideAt,
    Arg<double>? mainMaxWidth,
    Arg<Key?>? key,
  }) : this.mainArg = $initArg('main', main, null)!,
       this.sideArg = $initArg('side', side, null)!,
       this.onePaneArg = $initArg('onePane', onePane, null)!,
       this.sideAtArg = $initArg(
         'sideAt',
         sideAt,
         EnumArg<PaneSide>(.end, values: PaneSide.values),
       )!,
       this.mainMaxWidthArg = $initArg(
         'mainMaxWidth',
         mainMaxWidth,
         DoubleArg(ReadingColumn.readingWidth),
       )!,
       this.keyArg = $initArg('key', key, null);

  PaneLayoutArgs.fixed({
    required Widget Function(BuildContext, EdgeInsets) main,
    required Widget Function(BuildContext, EdgeInsets) side,
    required Widget Function(BuildContext, EdgeInsets) onePane,
    PaneSide sideAt = .end,
    double mainMaxWidth = ReadingColumn.readingWidth,
    Key? key,
  }) : this.mainArg = $initArg('main', Arg.fixed(main), null)!,
       this.sideArg = $initArg('side', Arg.fixed(side), null)!,
       this.onePaneArg = $initArg('onePane', Arg.fixed(onePane), null)!,
       this.sideAtArg = $initArg('sideAt', Arg.fixed(sideAt), null)!,
       this.mainMaxWidthArg = $initArg(
         'mainMaxWidth',
         Arg.fixed(mainMaxWidth),
         null,
       )!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<Widget Function(BuildContext, EdgeInsets)> mainArg;

  final Arg<Widget Function(BuildContext, EdgeInsets)> sideArg;

  final Arg<Widget Function(BuildContext, EdgeInsets)> onePaneArg;

  final Arg<PaneSide> sideAtArg;

  final Arg<double> mainMaxWidthArg;

  final Arg<Key?>? keyArg;

  Widget Function(BuildContext, EdgeInsets) get main => mainArg.value;

  Widget Function(BuildContext, EdgeInsets) get side => sideArg.value;

  Widget Function(BuildContext, EdgeInsets) get onePane => onePaneArg.value;

  PaneSide get sideAt => sideAtArg.value;

  double get mainMaxWidth => mainMaxWidthArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    mainArg,
    sideArg,
    onePaneArg,
    sideAtArg,
    mainMaxWidthArg,
    keyArg,
  ];
}
