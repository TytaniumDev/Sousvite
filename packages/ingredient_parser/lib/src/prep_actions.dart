import 'package:domain/domain.dart';

/// The prep [line] asks for before cooking starts, in the order the line
/// gives it: "2 jalapeños, seeded and thinly sliced" needs
/// [PrepAction.seed] then [PrepAction.slice].
///
/// A prep word that names a product you buy that way is not prep: "ground
/// cumin", "crushed red pepper", "1 can diced tomatoes", "toasted sesame
/// oil". Such words only count before the name; after a comma they are
/// always prep ("tomatoes, diced").
///
/// Measured against hand-labeled recipes, these rules catch nearly every
/// line that needs prep. Steps can name prep the line doesn't, as in
/// "Halve the nectarines"; `measuring`'s `stepPrepActions` finds those.
List<PrepAction> prepActions(String line) {
  final text = line.replaceAll(_spaces, ' ').trim();
  if (text.isEmpty) return const [];
  if (_impliedMince.hasMatch(text)) return const [.mince];
  final name = text.replaceAll(_parentheses, ' ').split(',').first;
  final productName = _product.hasMatch(name);
  final actions = <PrepAction>[];
  for (final match in _prepWords.allMatches(text)) {
    final word = match[0]!;
    if (productName && _inName(word, name)) continue;
    final action = _actionOf(match);
    // Pepper is ground at the table, not ahead.
    if (action == .grind && _pepper.hasMatch(text)) continue;
    if (!actions.contains(action)) actions.add(action);
  }
  return actions;
}

/// Each prep word, as a pattern, and the action it means.
const _words = <(String, PrepAction)>[
  ('chopped', .chop),
  ('diced', .dice),
  ('minced', .mince),
  ('sliced|into (?:thin |thick )?(?:rings|coins|rounds|strips|slices)', .slice),
  ('cubed|cubes', .cube),
  ('julienned|matchsticks', .julienne),
  ('halved', .halve),
  ('quartered', .quarter),
  ('cut|wedges|florets|chunks|bite[- ]sized?', .cut),
  ('torn', .tear),
  ('shredded', .shred),
  ('grated|grate', .grate),
  ('shaved', .shave),
  ('spiralized', .spiralize),
  ('zested|zest|grated rind', .zest),
  ('juiced|juice of|squeezed|for juicing', .juice),
  ('(?:lemon|lime|orange|grapefruit|citrus) juice', .juice),
  (
    'peeled|skinned|shelled|husked'
        '|(?:skins?|shells?|peels?) (?:removed|discarded)',
    .peel,
  ),
  ('cored', .core),
  ('seeded|deseeded|seeds? (?:removed|discarded)', .seed),
  ('pitted', .pit),
  ('stemmed|destemmed|stems? (?:removed|discarded)', .stem),
  ('trimmed|hulled|ends? (?:removed|trimmed)', .trim),
  ('deveined', .devein),
  ('crushed', .crush),
  ('smashed', .smash),
  ('mashed', .mash),
  ('pressed', .press),
  ('ground fresh|fresh(?:ly)? ground', .grind),
  ('rinsed|washed|scrubbed', .rinse),
  ('drained', .drain),
  ('strained', .strain),
  ('patted dry|pat (?:to )?dry|dried well', .patDry),
  ('beaten|whisked', .beat),
  ('separated|whites? only|yolks? only', .separate),
  ('melted', .melt),
  ('softened', .soften),
  ('room temp(?:erature)?', .roomTemperature),
  ('thawed|defrosted', .thaw),
  ('soaked', .soak),
  ('toasted', .toast),
  ('cooked|steamed|boiled|roasted|blanched', .cook),
];

final _prepWords = RegExp(
  '\\b(?:${[for (final (pattern, _) in _words) '($pattern)'].join('|')})\\b',
  caseSensitive: false,
);

PrepAction _actionOf(RegExpMatch match) {
  for (var group = 1; group <= _words.length; group++) {
    if (match[group] != null) return _words[group - 1].$2;
  }
  throw StateError('A prep word matched no group: ${match[0]}');
}

/// Whether [word] is part of the ingredient's [name], before any comma.
bool _inName(String word, String name) =>
    RegExp('\\b${RegExp.escape(word)}\\b', caseSensitive: false).hasMatch(name);

/// Names of foods bought already prepared.
final _product = RegExp(
  r'\b(?:cans?|canned|jars?|jarred|cartons?|frozen|store[- ]bought|candied'
  r'|pre-?\w+|smoked|slivered|sliced almonds'
  '|crushed (?:red )?(?:pepper|chili|chilli)|crushed tomato'
  r'|(?:diced|chopped|crushed|stewed|peeled|sliced) (?:\w+ )?tomato'
  '|shredded (?:coconut|cheese|mozzarella|cheddar|parmesan|carrots?'
  '|cabbage|coleslaw|hash browns)'
  '|toasted (?:sesame|coconut|wheat germ|nori)'
  r'|(?:dry|fire)[- ]roasted|roasted (?:\w+ )?(?:peanuts|cashews|almonds|red peppers?'
  '|seaweed|nori|sesame|garlic)'
  '|(?:dried|dehydrated) minced|minced (?:dried )?onion'
  '|riced cauliflower|mashed potato flakes|(?:bouillon|stock|ice) cubes?)',
  caseSensitive: false,
);

/// A volume of fresh ginger, garlic, or turmeric, which only comes minced
/// or grated: "1 tsp fresh ginger".
final _impliedMince = RegExp(
  r'\b(?:tsp|teaspoons?|tbsp|tablespoons?)\.?\s+(?:of\s+)?fresh\s+'
  r'(?:ginger|garlic|turmeric)\b',
  caseSensitive: false,
);

final _pepper = RegExp(r'\bpepper(?:corns?)?\b', caseSensitive: false);
final _spaces = RegExp(r'\s+');
final _parentheses = RegExp(r'\([^()]*\)');
