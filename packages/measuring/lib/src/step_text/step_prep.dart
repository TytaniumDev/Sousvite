import 'package:domain/domain.dart';
import 'package:measuring/src/step_text/step_part.dart';

/// The prep that a step's words give its ingredient mentions, by line:
/// "Halve the nectarines" needs [PrepAction.halve] for the nectarines, and
/// "Peel and dice the carrots, celery and onion" peels and dices all three.
///
/// A prep verb counts only when it starts a clause and is followed by the
/// mention, or by a list the mention is in. Work done in the pan ("smash
/// the tomatoes in the pot") or on something already cooked ("cut the
/// cooked salmon") is cooking, not prep, so it doesn't count.
///
/// [parts] are one step's smart step text, so a line is only found at its
/// first mention in the recipe.
Map<IngredientLineId, List<PrepAction>> stepPrepActions(List<StepPart> parts) {
  final clauses = _clauses(parts);
  final found = <IngredientLineId, List<PrepAction>>{};
  for (final clause in clauses) {
    if (_inThePan.hasMatch(clause.text)) continue;
    List<PrepAction>? verbs;
    for (final part in clause.parts) {
      switch (part) {
        case StepWords(:final text):
          final lead = _leadingVerbs.firstMatch(text);
          if (lead != null) {
            verbs = _verbsIn(lead[0]!);
          } else if (!_listGlue.hasMatch(text)) {
            verbs = null;
          }
        case StepMention(:final lineId):
          if (verbs != null) found.putIfAbsent(lineId, () => verbs!);
      }
    }
  }
  return found;
}

/// Each imperative prep verb and the action it means.
const _verbs = <String, PrepAction>{
  'chop': .chop,
  'dice': .dice,
  'mince': .mince,
  'slice': .slice,
  'cube': .cube,
  'julienne': .julienne,
  'halve': .halve,
  'quarter': .quarter,
  'cut': .cut,
  'tear': .tear,
  'shred': .shred,
  'grate': .grate,
  'shave': .shave,
  'spiralize': .spiralize,
  'zest': .zest,
  'juice': .juice,
  'squeeze': .juice,
  'peel': .peel,
  'core': .core,
  'seed': .seed,
  'pit': .pit,
  'stem': .stem,
  'trim': .trim,
  'hull': .trim,
  'devein': .devein,
  'crush': .crush,
  'smash': .smash,
  'mash': .mash,
  'press': .press,
  'grind': .grind,
  'rinse': .rinse,
  'wash': .rinse,
  'soak': .soak,
  'thaw': .thaw,
  'defrost': .thaw,
  'pat': .patDry,
};

final String _verbPattern = _verbs.keys.join('|');

/// Prep verbs at the start of a clause, then up to four filler words, at
/// the end of the words before a mention: "Peel and thinly slice the ".
final _leadingVerbs = RegExp(
  [
    r'(?:^|[,:]\s*|\b(?:then|and|first|now|meanwhile)\s+)\s*',
    r'(?:\w+ly\s+)?(?:',
    _verbPattern,
    r')\b(?:\s+(?:and|&|or|then)\s+(?:\w+ly\s+)?(?:',
    _verbPattern,
    r')\b)*',
    r'(?:\s+(?:dry|the|your|a|an|all|of|fresh|whole|\w+ly))*\s*$',
  ].join(),
  caseSensitive: false,
);

/// Words between two mentions of one list: ", ", " and the ".
final _listGlue = RegExp(
  r'^[\s,&]*(?:(?:and|or|the|your|some)\b[\s,&]*)*$',
  caseSensitive: false,
);

final _verbWord = RegExp('\\b(?:$_verbPattern)\\b', caseSensitive: false);

List<PrepAction> _verbsIn(String text) => [
  ...{
    for (final match in _verbWord.allMatches(text))
      _verbs[match[0]!.toLowerCase()]!,
  },
];

/// Words that put a clause in the pan.
final _inThePan = RegExp(
  r'\b(?:pot|pan|skillet|wok|dutch oven|saucepan)\b',
  caseSensitive: false,
);

final _clauseEnd = RegExp('[.;!?]');

/// [parts] split into clauses at sentence and semicolon breaks.
List<({String text, List<StepPart> parts})> _clauses(List<StepPart> parts) {
  final clauses = <({String text, List<StepPart> parts})>[];
  var text = StringBuffer();
  var current = <StepPart>[];
  void close() {
    if (current.isNotEmpty) {
      clauses.add((text: text.toString(), parts: current));
    }
    text = StringBuffer();
    current = [];
  }

  for (final part in parts) {
    switch (part) {
      case StepMention(:final original):
        current.add(part);
        text.write(original);
      case StepWords(text: final words):
        var start = 0;
        for (final end in _clauseEnd.allMatches(words)) {
          final piece = words.substring(start, end.end);
          current.add(StepWords(piece));
          text.write(piece);
          close();
          start = end.end;
        }
        if (start < words.length) {
          final rest = words.substring(start);
          current.add(StepWords(rest));
          text.write(rest);
        }
    }
  }
  close();
  return clauses;
}
