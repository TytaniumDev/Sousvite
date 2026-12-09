import 'package:domain/domain.dart';
import 'package:ingredient_parser/ingredient_parser.dart';

/// Tablespoons of minced ginger from an inch of ginger root. A knob is
/// about an inch, so "1 knob ginger" makes about 1 Tbsp minced.
const Quantity mincedGingerTablespoonsPerInch = Quantity.one;

final _ginger = RegExp(r'\bginger\b', caseSensitive: false);
final _rootCountWord = RegExp(
  r'^(?:knobs?|inch(?:es)?)$',
  caseSensitive: false,
);
final _pieceCountWord = RegExp(r'^(?:pieces?|chunks?)$', caseSensitive: false);

// A size in inches in the name, as the parser keeps it: "1-inch piece
// ginger", "1 ½ inch piece ginger".
final _inches = RegExp(
  r'(\d+(?:\.\d+)?(?:\s+\d+/\d+|\s*[¼½¾⅓⅔])?|\d+/\d+|[¼½¾⅓⅔])'
  r'\s*-?\s*(?:inch(?:es)?\b|in\b|")',
  caseSensitive: false,
);

/// How many inches of ginger root one of an amount's counted things is,
/// so it can be shown as minced ginger: 1 for "1 knob ginger" or "1 inch
/// ginger", and 2 for "1 (2-inch) piece ginger". Null for anything else,
/// such as "1 Tbsp minced ginger" or a piece with no size.
Quantity? gingerRootInches({
  required String name,
  required Unit? unit,
  required String? countWord,
}) {
  if (!_ginger.hasMatch(name)) return null;
  if (unit == null && countWord != null && _rootCountWord.hasMatch(countWord)) {
    return Quantity.one;
  }
  final piece =
      unit == .piece ||
      unit == null && countWord != null && _pieceCountWord.hasMatch(countWord);
  if (!piece) return null;
  final size = _inches.firstMatch(name)?.group(1);
  return size == null ? null : parseIngredientLine(size).quantity;
}

/// Extensions for showing ginger root as minced ginger.
extension MincedGinger on Amount {
  /// This many pieces of ginger root, each [inchesEach] long, as
  /// tablespoons of minced ginger.
  Amount asMincedGinger(Quantity inchesEach) => Amount(
    quantity * inchesEach * mincedGingerTablespoonsPerInch,
    Unit.tablespoon,
  );
}
