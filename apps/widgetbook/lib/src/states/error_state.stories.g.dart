// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering, unused_element, strict_raw_type

part of 'error_state.stories.dart';

// **************************************************************************
// StoryGenerator
// **************************************************************************

typedef _Component = Component<ErrorState, StoryArgs<ErrorState>>;
typedef _Scenario = ErrorStateScenario;
typedef _Defaults = ErrorStateDefaults;
typedef _Story = ErrorStateStory;
typedef _Args = ErrorStateArgs;
final ErrorStateComponent = Component<ErrorState, StoryArgs<ErrorState>>(
  name: 'ErrorState',
  path: 'states',
  docComment: r'''What went wrong and what to do next, with a retry button
(DESIGN_SYSTEM.md §9.2, §10.8). No apology, no error codes (§11).''',
  stories: [$Default..$generatedName = 'Default'],
);
typedef ErrorStateScenario = Scenario<ErrorState, ErrorStateArgs>;
typedef ErrorStateDefaults = Defaults<ErrorState, ErrorStateArgs>;

class ErrorStateStory extends Story<ErrorState, ErrorStateArgs> {
  ErrorStateStory({
    super.name,
    super.designLink,
    SetupBuilder<ErrorState, ErrorStateArgs>? setup,
    super.modes,
    required super.args,
    StoryWidgetBuilder<ErrorState, ErrorStateArgs>? builder,
    super.scenarios,
    super.excludeFromTests,
  }) : super(
         builder:
             builder ??
             (context, args) => ErrorState(
               title: args.title,
               message: args.message,
               retryLabel: args.retryLabel,
               onRetry: args.onRetry,
               key: args.key,
             ),
         setup: setup ?? defaults.setup!,
       );
}

class ErrorStateArgs extends StoryArgs<ErrorState> {
  ErrorStateArgs({
    Arg<String>? title,
    Arg<String>? message,
    Arg<String>? retryLabel,
    required Arg<void Function()> onRetry,
    Arg<Key?>? key,
  }) : this.titleArg = $initArg('title', title, StringArg(''))!,
       this.messageArg = $initArg('message', message, StringArg(''))!,
       this.retryLabelArg = $initArg('retryLabel', retryLabel, StringArg(''))!,
       this.onRetryArg = $initArg('onRetry', onRetry, null)!,
       this.keyArg = $initArg('key', key, null);

  ErrorStateArgs.fixed({
    String title = '',
    String message = '',
    String retryLabel = '',
    required void Function() onRetry,
    Key? key,
  }) : this.titleArg = $initArg('title', Arg.fixed(title), null)!,
       this.messageArg = $initArg('message', Arg.fixed(message), null)!,
       this.retryLabelArg = $initArg(
         'retryLabel',
         Arg.fixed(retryLabel),
         null,
       )!,
       this.onRetryArg = $initArg('onRetry', Arg.fixed(onRetry), null)!,
       this.keyArg = $initArg('key', key == null ? null : Arg.fixed(key), null);

  final Arg<String> titleArg;

  final Arg<String> messageArg;

  final Arg<String> retryLabelArg;

  final Arg<void Function()> onRetryArg;

  final Arg<Key?>? keyArg;

  String get title => titleArg.value;

  String get message => messageArg.value;

  String get retryLabel => retryLabelArg.value;

  void Function() get onRetry => onRetryArg.value;

  Key? get key => keyArg?.value;

  @override
  List<Arg?> get list => [
    titleArg,
    messageArg,
    retryLabelArg,
    onRetryArg,
    keyArg,
  ];
}
