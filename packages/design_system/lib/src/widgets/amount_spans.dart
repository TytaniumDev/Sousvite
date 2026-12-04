import 'package:material_ui/material_ui.dart';

/// Internal: the spans of an amount's [text], with each fraction glyph
/// drawn [fractionScale] times the size of the digits around it
/// (DESIGN_SYSTEM.md §5.4).
///
/// Fraction glyphs are about cap height, so at the same size as the
/// digits their small numerals are hard to read: "¼ tsp". A larger glyph
/// keeps the line as tall as before, because its line height shrinks by
/// the same factor.
///
/// [style] is the amount's resolved style, which gives the size to scale
/// from. A [semanticsLabel] is read in place of the whole amount.
///
/// `AmountText` and `StepText` use it, so an amount looks the same on its
/// own and inside a step.
List<InlineSpan> amountSpans(
  String text, {
  required TextStyle style,
  String? semanticsLabel,
}) {
  final fontSize = style.fontSize;
  final parts = _split(text);
  if (fontSize == null || parts.length == 1 && !_isFraction(parts.single)) {
    return [TextSpan(text: text, semanticsLabel: semanticsLabel)];
  }
  final height = style.height;
  final fraction = TextStyle(
    fontSize: fontSize * fractionScale,
    height: height == null ? null : height / fractionScale,
  );
  return [
    for (final (index, part) in parts.indexed)
      TextSpan(
        text: part,
        style: _isFraction(part) ? fraction : null,
        // The label stands for the whole amount, so the first part reads
        // it and the rest read nothing.
        semanticsLabel: semanticsLabel == null
            ? null
            : index == 0
            ? semanticsLabel
            : '',
      ),
  ];
}

/// How much larger a fraction glyph is than the digits around it.
const double fractionScale = 1.25;

// The vulgar fraction glyphs: ¼ ½ ¾ and ⅐ through ⅞.
final _fraction = RegExp('[¼-¾⅐-⅞]');

bool _isFraction(String part) => _fraction.hasMatch(part);

/// [text] cut into runs, each fraction glyph a run of its own.
List<String> _split(String text) {
  final parts = <String>[];
  var start = 0;
  for (final match in _fraction.allMatches(text)) {
    if (match.start > start) parts.add(text.substring(start, match.start));
    parts.add(match.group(0)!);
    start = match.end;
  }
  if (start < text.length || parts.isEmpty) parts.add(text.substring(start));
  return parts;
}
