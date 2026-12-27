// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'recipe_card.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<RecipeCard, StoryArgs<RecipeCard>>;
typedef _Scenario = RecipeCardScenario;
typedef _Defaults = RecipeCardDefaults;
typedef _Story = RecipeCardStory;
typedef _Args = RecipeCardArgs;
final RecipeCardComponent = Component<RecipeCard, StoryArgs<RecipeCard>>(
  name: 'RecipeCard',
  path: 'recipes',
  docComment:
      r'''A recipe in a list or grid: photo, name in the serif, total time,
calories per serving, and optional badges (DESIGN_SYSTEM.md §9.2).

The parent sets the width; the photo keeps a 4:3 shape and the name
wraps onto two lines at most. The photo sits [inset] inside the card's
ink, with corners kept concentric with the card's (§6.4). A screen
reader reads the card as one button.''',
  stories: [
    $Default..$generatedName = 'Default',
    $Experiment..$generatedName = 'Experiment',
  ],
);
typedef RecipeCardScenario = Scenario<RecipeCard, RecipeCardArgs>;
typedef RecipeCardDefaults = Defaults<RecipeCard, RecipeCardArgs>;

class RecipeCardStory extends Story<RecipeCard, RecipeCardArgs> {
  RecipeCardStory({
    super.name,
    super.designLink,
    SetupBuilder<RecipeCard, RecipeCardArgs>? setup,
    super.modes,
    RecipeCardArgs? args,
    StoryWidgetBuilder<RecipeCard, RecipeCardArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         args: args ?? RecipeCardArgs(),
         builder:
             builder ??
             (context, args) => RecipeCard(
               title: args.title,
               image: args.image,
               totalTimeLabel: args.totalTimeLabel,
               caloriesLabel: args.caloriesLabel,
               badges: args.badges,
               onTap: args.onTap,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class RecipeCardArgs extends StoryArgs<RecipeCard> {
  RecipeCardArgs({
    Arg<String>? title,
    Arg<ImageProvider<Object>?>? image,
    Arg<String?>? totalTimeLabel,
    Arg<String?>? caloriesLabel,
    Arg<List<Widget>>? badges,
    Arg<void Function()?>? onTap,
    Arg<Key?>? key,
  }) : this.titleArg = $initArg('title', title, StringArg(''))!,
       this.imageArg = $initArg('image', image, null),
       this.totalTimeLabelArg = $initArg(
         'totalTimeLabel',
         totalTimeLabel,
         NullableStringArg(null),
       )!,
       this.caloriesLabelArg = $initArg(
         'caloriesLabel',
         caloriesLabel,
         NullableStringArg(null),
       )!,
       this.badgesArg = $initArg('badges', badges, ConstArg(const []))!,
       this.onTapArg = $initArg('onTap', onTap, null),
       this.keyArg = $initArg('key', key, null);

  RecipeCardArgs.fixed({
    String title = '',
    ImageProvider<Object>? image,
    String? totalTimeLabel = null,
    String? caloriesLabel = null,
    List<Widget> badges = const [],
    void Function()? onTap,
    Key? key,
  }) : this.titleArg = $initArg('title', Arg.fixed(title), null)!,
       this.imageArg = $initArg(
         'image',
         image == null ? null : Arg.fixed(image),
         null,
       ),
       this.totalTimeLabelArg = $initArg(
         'totalTimeLabel',
         totalTimeLabel == null ? null : Arg.fixed(totalTimeLabel),
         null,
       ),
       this.caloriesLabelArg = $initArg(
         'caloriesLabel',
         caloriesLabel == null ? null : Arg.fixed(caloriesLabel),
         null,
       ),
       this.badgesArg = $initArg('badges', Arg.fixed(badges), null)!,
       this.onTapArg = $initArg(
         'onTap',
         onTap == null ? null : Arg.fixed(onTap),
         null,
       ),
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<String> titleArg;

  final Arg<ImageProvider<Object>?>? imageArg;

  final Arg<String?>? totalTimeLabelArg;

  final Arg<String?>? caloriesLabelArg;

  final Arg<List<Widget>> badgesArg;

  final Arg<void Function()?>? onTapArg;

  final Arg<Key?>? keyArg;

  String get title => titleArg.value;

  ImageProvider<Object>? get image => imageArg?.value;

  String? get totalTimeLabel => totalTimeLabelArg?.value;

  String? get caloriesLabel => caloriesLabelArg?.value;

  List<Widget> get badges => badgesArg.value;

  void Function()? get onTap => onTapArg?.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    titleArg,
    imageArg,
    totalTimeLabelArg,
    caloriesLabelArg,
    badgesArg,
    onTapArg,
    keyArg,
  ];
}
