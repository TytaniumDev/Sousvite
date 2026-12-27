// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'reading_column.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<ReadingColumn, StoryArgs<ReadingColumn>>;
typedef _Scenario = ReadingColumnScenario;
typedef _Defaults = ReadingColumnDefaults;
typedef _Story = ReadingColumnStory;
typedef _Args = ReadingColumnArgs;
final ReadingColumnComponent =
    Component<ReadingColumn, StoryArgs<ReadingColumn>>(
      name: 'ReadingColumn',
      path: 'layout',
      docComment: r'''Keeps a page's content in a centered column, at most [maxWidth] wide
(DESIGN_SYSTEM.md §6.3), so text and fields never stretch across a
tablet or a browser window.

[builder] gets the side insets that center the column. Give them to a
scroll view's `padding` (or a `SliverPadding`), so the scroll view
itself still fills the window: it scrolls from anywhere, and its
scrollbar stays at the window's edge.

```dart
ReadingColumn(
  builder: (context, insets) => ListView(
    padding: insets + const EdgeInsets.all(AppSpacing.space4),
    children: [...],
  ),
)
```

The content pads itself by [contentPadding], as list tiles do, so the
insets only add what's left of the window margin: none on a phone, and
8 dp on wider windows, for 24 dp in all.''',
      stories: [$Page..$generatedName = 'Page'],
    );
typedef ReadingColumnScenario = Scenario<ReadingColumn, ReadingColumnArgs>;
typedef ReadingColumnDefaults = Defaults<ReadingColumn, ReadingColumnArgs>;

class ReadingColumnStory extends Story<ReadingColumn, ReadingColumnArgs> {
  ReadingColumnStory({
    super.name,
    super.designLink,
    super.setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<ReadingColumn, ReadingColumnArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => ReadingColumn(
               builder: args.builder,
               maxWidth: args.maxWidth,
               key: args.key,
             ),
       );
}

class ReadingColumnArgs extends StoryArgs<ReadingColumn> {
  ReadingColumnArgs({
    required Arg<Widget Function(BuildContext, EdgeInsets)> builder,
    Arg<double>? maxWidth,
    Arg<Key?>? key,
  }) : this.builderArg = $initArg('builder', builder, null)!,
       this.maxWidthArg = $initArg(
         'maxWidth',
         maxWidth,
         DoubleArg(ReadingColumn.readingWidth),
       )!,
       this.keyArg = $initArg('key', key, null);

  ReadingColumnArgs.fixed({
    required Widget Function(BuildContext, EdgeInsets) builder,
    double maxWidth = ReadingColumn.readingWidth,
    Key? key,
  }) : this.builderArg = $initArg('builder', Arg.fixed(builder), null)!,
       this.maxWidthArg = $initArg('maxWidth', Arg.fixed(maxWidth), null)!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<Widget Function(BuildContext, EdgeInsets)> builderArg;

  final Arg<double> maxWidthArg;

  final Arg<Key?>? keyArg;

  Widget Function(BuildContext, EdgeInsets) get builder => builderArg.value;

  double get maxWidth => maxWidthArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [builderArg, maxWidthArg, keyArg];
}
