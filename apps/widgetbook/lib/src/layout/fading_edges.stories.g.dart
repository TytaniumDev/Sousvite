// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'fading_edges.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<FadingEdges, StoryArgs<FadingEdges>>;
typedef _Scenario = FadingEdgesScenario;
typedef _Defaults = FadingEdgesDefaults;
typedef _Story = FadingEdgesStory;
typedef _Args = FadingEdgesArgs;
final FadingEdgesComponent = Component<FadingEdges, StoryArgs<FadingEdges>>(
  name: 'FadingEdges',
  path: 'layout',
  docComment:
      r'''Fades a scroll view's content out at an edge while more of it is
scrolled past that edge, so a list never ends in a hard line under an
app bar or above a button (DESIGN_SYSTEM.md §10).

Wrap every scroll view in it; the `fade_scroll_views` lint checks this.

```dart
FadingEdges(
  child: ListView(children: [...]),
)
```

Each edge always fades to fully transparent, so nothing is ever cut off
in a visible line. The fade is as tall as the content scrolled past that
edge, up to [extent]: an edge is sharp at the very top or bottom of the
list, the fade grows over the first [extent] scrolled, and a short list
that doesn't scroll has no fade at all. Only the scroll view
directly below it counts: a horizontal list inside a vertical one gets
its own [FadingEdges].

Scrolling never rebuilds anything: the fade is repainted, not rebuilt.''',
  stories: [$List..$generatedName = 'List'],
);
typedef FadingEdgesScenario = Scenario<FadingEdges, FadingEdgesArgs>;
typedef FadingEdgesDefaults = Defaults<FadingEdges, FadingEdgesArgs>;

class FadingEdgesStory extends Story<FadingEdges, FadingEdgesArgs> {
  FadingEdgesStory({
    super.name,
    super.designLink,
    super.setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<FadingEdges, FadingEdgesArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => FadingEdges(
               child: args.child,
               extent: args.extent,
               fadeStart: args.fadeStart,
               key: args.key,
             ),
       );
}

class FadingEdgesArgs extends StoryArgs<FadingEdges> {
  FadingEdgesArgs({
    required Arg<Widget> child,
    Arg<double>? extent,
    Arg<bool>? fadeStart,
    Arg<Key?>? key,
  }) : this.childArg = $initArg('child', child, null)!,
       this.extentArg = $initArg(
         'extent',
         extent,
         DoubleArg(FadingEdges.defaultExtent),
       )!,
       this.fadeStartArg = $initArg('fadeStart', fadeStart, BoolArg(true))!,
       this.keyArg = $initArg('key', key, null);

  FadingEdgesArgs.fixed({
    required Widget child,
    double extent = FadingEdges.defaultExtent,
    bool fadeStart = true,
    Key? key,
  }) : this.childArg = $initArg('child', Arg.fixed(child), null)!,
       this.extentArg = $initArg('extent', Arg.fixed(extent), null)!,
       this.fadeStartArg = $initArg('fadeStart', Arg.fixed(fadeStart), null)!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<Widget> childArg;

  final Arg<double> extentArg;

  final Arg<bool> fadeStartArg;

  final Arg<Key?>? keyArg;

  Widget get child => childArg.value;

  double get extent => extentArg.value;

  bool get fadeStart => fadeStartArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [childArg, extentArg, fadeStartArg, keyArg];
}
