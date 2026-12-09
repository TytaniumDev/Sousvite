import 'package:ingredient_parser/src/prep_actions.dart';

/// Whether [line] is a dried spice, dried herb, or spice blend: the kind
/// of ingredient cooks measure into a small bowl ahead, so a step can add
/// them all at once. "1 tsp ground cumin", "2 bay leaves", "1 tablespoon
/// curry powder", "1/2 teaspoon dried oregano".
///
/// Fresh herbs, fresh ginger or turmeric, garlic cloves, pastes, sauces,
/// and oils are not spices, and neither is anything added "to taste" or
/// "for serving". Salt and black pepper are [isSaltOrPepper].
bool isSpice(String line) {
  final name = _nameOf(line);
  if (name.isEmpty || _notSpice.hasMatch(name) || _toTaste.hasMatch(line)) {
    return false;
  }
  if (_garlicClove.hasMatch(name)) return false;
  return _spice.hasMatch(name) ||
      (_dried.hasMatch(name) && _herb.hasMatch(name)) ||
      (_spoon.hasMatch(line) &&
          _spoonedSpice.hasMatch(name) &&
          prepActions(line).isEmpty);
}

/// Whether [line] is salt or black pepper, measured into a dish rather
/// than added to taste: "1 1/2 teaspoons fine sea salt", "1/2 tsp ground
/// black pepper". These go in a spice bowl only beside a spice.
bool isSaltOrPepper(String line) {
  final name = _nameOf(line);
  if (name.isEmpty || _toTaste.hasMatch(line)) return false;
  if (_notSpice.hasMatch(name.replaceAll(_freshlyGround, ''))) return false;
  return _saltOrPepper.hasMatch(name);
}

/// The name part of [line]: before any comma, without parentheses.
String _nameOf(String line) => line
    .replaceAll(_parentheses, ' ')
    .split(',')
    .first
    .replaceAll(_spaces, ' ')
    .trim();

/// Spices and blends, and the dried forms of fresh foods.
final _spice = RegExp(
  r'\b(?:cumin|coriander seeds?|ground coriander|turmeric|paprika|pimen[tó]n'
  '|cayenne|chil[ie] (?:powder|flakes)|chilli (?:powder|flakes)'
  '|(?:chipotle|ancho|guajillo|kashmiri) (?:chil[ie] )?powder'
  '|red pepper flakes|crushed red pepper|pepper flakes|aleppo|urfa'
  '|gochugaru|white pepper|peppercorns?|sichuan pepper|szechuan pepper'
  r'|garam masala|chaat masala|\w+ masala powder|curry powder'
  '|five[- ]spice|cinnamon|nutmeg|mace|cloves?|allspice|cardamom'
  '|ground ginger|ginger powder|dried ginger|garlic powder|granulated garlic'
  '|onion powder|granulated onion|dried onion|onion flakes'
  '|mustard (?:seeds?|powder)|dry mustard|ground mustard'
  '|fennel seeds?|ground fennel|caraway|fenugreek|methi|nigella|kalonji'
  '|star anise|anise(?:seeds?)?|saffron|sumac|za.?atar|berbere'
  '|ras el hanout|baharat|dukkah|shichimi|togarashi|asafoetida|hing|amchur'
  '|mango powder|celery (?:seeds?|salt)|bay lea(?:f|ves)|curry lea(?:f|ves)'
  '|oregano|italian seasoning|herbes de provence|old bay'
  r'|seasoning|spices?|ground (?:cloves|allspice|cardamom|mace))\b',
  caseSensitive: false,
);

/// Herbs that count once dried: "dried thyme", "dry basil".
final _herb = RegExp(
  r'\b(?:thyme|basil|rosemary|sage|dill|parsley|marjoram|tarragon|mint'
  r'|chives|savory|lavender|oregano|chil[ie]s?)\b',
  caseSensitive: false,
);

/// Spices named without "ground" that a spoon measure shows are ground:
/// "1 teaspoon coriander".
final _spoonedSpice = RegExp(
  r'^[^a-z]*(?:\w+ )?coriander$',
  caseSensitive: false,
);

final _spoon = RegExp(
  r'\b(?:tsp|teaspoons?|tbsp|tablespoons?|tb)\b',
  caseSensitive: false,
);

final _saltOrPepper = RegExp(
  r'\bsalt\b|(?<!(?:bell|red|green|yellow|orange|sweet|hot|chil[ie]|cayenne'
  '|jalape[ñn]o|banana|poblano|serrano|aleppo|sichuan|szechuan|white|lemon'
  r'|urfa|piquillo|cherry|shishito|habanero|scotch bonnet) )\bpepper\b',
  caseSensitive: false,
);

/// "freshly ground" black pepper is still measured pepper.
final _freshlyGround = RegExp(r'\bfresh(?:ly)? ground\b', caseSensitive: false);

final _dried = RegExp(r'\b(?:dried|dry)\b', caseSensitive: false);

/// Names that are never a spice, even with a spice word in them.
final _notSpice = RegExp(
  r'\b(?:fresh|paste|sauce|oil|extract|sugar|butter|vinegar|stock|broth'
  '|chutney|yogurt|tea|syrup|honey|flour|candies|candy|cube'
  r'|no[- ]salt|salt[- ]free)\b',
  caseSensitive: false,
);

/// "4 garlic cloves", "2 cloves garlic": a clove that is garlic.
final _garlicClove = RegExp(
  r'(?<!granulated )\bgarlic\b(?!\s*(?:powder|granules|salt))',
  caseSensitive: false,
);

/// Added at the table or the end, not measured ahead: "to taste",
/// "for serving".
final _toTaste = RegExp(
  r'(?<!(?:or|more) )\bto taste\b|\b(?:for (?:serving|garnish|sprinkling|topping|seasoning|dusting))\b',
  caseSensitive: false,
);

final _spaces = RegExp(r'\s+');
final _parentheses = RegExp(r'\([^()]*\)');
