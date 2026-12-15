import 'dart:math';

import 'package:domain/domain.dart';
import 'package:ingredient_parser/ingredient_parser.dart';

/// [line] with its amount, unit, count word, name, and preparation filled
/// in from [parsed], the parser's reading of its raw text
/// (ENGINEERING.md §12).
///
/// An ingredient line has no field for a size, so it stays in the name as
/// written: "1 large egg" is named "large egg". The raw text keeps
/// everything else, such as a container size.
///
/// An amount for one serving, "4 slices bread per serving", is stored for
/// the whole batch: times the recipe's [servings], so 8 slices for 2
/// servings. Everything that reads amounts, such as nutrition, the grocery
/// list, and scaling, then works as for any other line.
IngredientLine withParsedParts(
  IngredientLine line,
  ParsedLine parsed, {
  required Quantity servings,
}) {
  final times = parsed.perServing ? servings : Quantity.one;
  return line.copyWith(
    quantity: _times(parsed.quantity, times),
    quantityMax: _times(parsed.quantityMax, times),
    unit: parsed.unit,
    countWord: parsed.countWord,
    name: _nameWithSize(parsed),
    preparation: parsed.preparation,
  );
}

Quantity? _times(Quantity? quantity, Quantity factor) =>
    quantity == null ? null : quantity * factor;

/// The span of [ParsedLine.text] from the size to the end of the name, or
/// the parsed name when there is no size or they can't both be found.
String? _nameWithSize(ParsedLine parsed) {
  final ParsedLine(:name, :size, :text) = parsed;
  if (name == null || size == null) return name;
  final matches = [
    for (final part in [size, name])
      RegExp(
        '\\b${RegExp.escape(part)}\\b',
        caseSensitive: false,
      ).firstMatch(text),
  ];
  if (matches case [final a?, final b?]) {
    return text.substring(min(a.start, b.start), max(a.end, b.end));
  }
  return name;
}
