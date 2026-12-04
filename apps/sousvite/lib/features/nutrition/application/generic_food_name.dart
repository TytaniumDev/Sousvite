import 'package:domain/domain.dart';

/// The generic name a recipe gives a packaged [food]: "High Protein Tofu"
/// for Wildwood Organic's "Wildwood Organic High Protein Tofu (Super
/// Firm), 14 oz". Its capitals stay as the label writes them.
///
/// Drops the brand when the name starts with it, anything in brackets or
/// after a comma, and package sizes and counts. Falls back to the whole
/// name when nothing would be left.
String genericFoodName(Food food) {
  final name = food.name.trim();
  final generic = _withoutBrand(
    name.replaceAll(_bracketed, ' ').split(',').first,
    food.brand,
  ).replaceAll(_packageSize, ' ').replaceAll(_spaces, ' ');
  final trimmed = generic.replaceAll(_edgePunctuation, '');
  return trimmed.isEmpty ? name : trimmed;
}

/// Text in round or square brackets, as in "(Super Firm)".
final _bracketed = RegExp(r'\([^)]*\)?|\[[^\]]*\]?');

/// A package size, with an optional "4 x" before it ("14 oz", "4 x 100g",
/// "1.5 L"), or a count ("12 ct", "6-pack").
final _packageSize = RegExp(
  r'(?:\b\d+\s*[x×]\s*)?\b\d+(?:[.,]\d+)?\s*'
  r'(?:fl\.?\s*oz|oz|lbs?|kg|g|mg|ml|cl|l)\b\.?'
  r'|\b\d+\s*-?\s*(?:ct|count|pack|pk)\b\.?',
  caseSensitive: false,
);

final _spaces = RegExp(r'\s+');

/// Spaces and joining marks left at either end once parts are dropped.
final _edgePunctuation = RegExp(r'^[\s\-–—&/:;.+]+|[\s\-–—&/:;.+]+$');

/// A run of letters.
final _letters = RegExp(r'\p{L}+', unicode: true);

/// [name] without [brand] at its start, ignoring case.
String _withoutBrand(String name, String? brand) {
  final trimmed = name.trim();
  final prefix = brand?.trim().toLowerCase() ?? '';
  if (prefix.isEmpty || !trimmed.toLowerCase().startsWith(prefix)) {
    return trimmed;
  }
  final rest = trimmed.substring(prefix.length);
  // "Wildwood Organic" doesn't start "Wildwoods Tofu".
  return rest.isEmpty || rest.startsWith(_letters) ? trimmed : rest;
}
