// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'page_scaffold.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<PageScaffold, StoryArgs<PageScaffold>>;
typedef _Scenario = PageScaffoldScenario;
typedef _Defaults = PageScaffoldDefaults;
typedef _Story = PageScaffoldStory;
typedef _Args = PageScaffoldArgs;
final PageScaffoldComponent = Component<PageScaffold, StoryArgs<PageScaffold>>(
  name: 'PageScaffold',
  path: 'layout',
  docComment: r'''A page with an app bar that gets out of the way (DESIGN_SYSTEM.md §10.12).

The app bar slides away as the page's scroll view scrolls down and snaps
back the moment it scrolls up, so its actions are never more than a
small scroll away. Its actions end with the [PageActions] the app puts
on every page, such as Send feedback.

The body's vertical scroll views follow the app bar when they use the
default controller, as they do unless given one. A body that doesn't
scroll keeps the app bar in place, as does a page that turns off
[hideOnScroll].''',
  stories: [$ScrollingPage..$generatedName = 'ScrollingPage'],
);
typedef PageScaffoldScenario = Scenario<PageScaffold, PageScaffoldArgs>;
typedef PageScaffoldDefaults = Defaults<PageScaffold, PageScaffoldArgs>;

class PageScaffoldStory extends Story<PageScaffold, PageScaffoldArgs> {
  PageScaffoldStory({
    super.name,
    super.designLink,
    super.setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<PageScaffold, PageScaffoldArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => PageScaffold(
               body: args.body,
               title: args.title,
               leading: args.leading,
               actions: args.actions,
               showPageActions: args.showPageActions,
               floatingActionButton: args.floatingActionButton,
               hideOnScroll: args.hideOnScroll,
               key: args.key,
             ),
       );
}

class PageScaffoldArgs extends StoryArgs<PageScaffold> {
  PageScaffoldArgs({
    required Arg<Widget> body,
    Arg<Widget?>? title,
    Arg<Widget?>? leading,
    Arg<List<Widget>>? actions,
    Arg<bool>? showPageActions,
    Arg<Widget?>? floatingActionButton,
    Arg<bool>? hideOnScroll,
    Arg<Key?>? key,
  }) : this.bodyArg = $initArg('body', body, null)!,
       this.titleArg = $initArg('title', title, null),
       this.leadingArg = $initArg('leading', leading, null),
       this.actionsArg = $initArg('actions', actions, ConstArg(const []))!,
       this.showPageActionsArg = $initArg(
         'showPageActions',
         showPageActions,
         BoolArg(true),
       )!,
       this.floatingActionButtonArg = $initArg(
         'floatingActionButton',
         floatingActionButton,
         null,
       ),
       this.hideOnScrollArg = $initArg(
         'hideOnScroll',
         hideOnScroll,
         BoolArg(true),
       )!,
       this.keyArg = $initArg('key', key, null);

  PageScaffoldArgs.fixed({
    required Widget body,
    Widget? title,
    Widget? leading,
    List<Widget> actions = const [],
    bool showPageActions = true,
    Widget? floatingActionButton,
    bool hideOnScroll = true,
    Key? key,
  }) : this.bodyArg = $initArg('body', Arg.fixed(body), null)!,
       this.titleArg = $initArg(
         'title',
         title == null ? null : Arg.fixed(title),
         null,
       ),
       this.leadingArg = $initArg(
         'leading',
         leading == null ? null : Arg.fixed(leading),
         null,
       ),
       this.actionsArg = $initArg('actions', Arg.fixed(actions), null)!,
       this.showPageActionsArg = $initArg(
         'showPageActions',
         Arg.fixed(showPageActions),
         null,
       )!,
       this.floatingActionButtonArg = $initArg(
         'floatingActionButton',
         floatingActionButton == null ? null : Arg.fixed(floatingActionButton),
         null,
       ),
       this.hideOnScrollArg = $initArg(
         'hideOnScroll',
         Arg.fixed(hideOnScroll),
         null,
       )!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<Widget> bodyArg;

  final Arg<Widget?>? titleArg;

  final Arg<Widget?>? leadingArg;

  final Arg<List<Widget>> actionsArg;

  final Arg<bool> showPageActionsArg;

  final Arg<Widget?>? floatingActionButtonArg;

  final Arg<bool> hideOnScrollArg;

  final Arg<Key?>? keyArg;

  Widget get body => bodyArg.value;

  Widget? get title => titleArg?.value;

  Widget? get leading => leadingArg?.value;

  List<Widget> get actions => actionsArg.value;

  bool get showPageActions => showPageActionsArg.value;

  Widget? get floatingActionButton => floatingActionButtonArg?.value;

  bool get hideOnScroll => hideOnScrollArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    bodyArg,
    titleArg,
    leadingArg,
    actionsArg,
    showPageActionsArg,
    floatingActionButtonArg,
    hideOnScrollArg,
    keyArg,
  ];
}
