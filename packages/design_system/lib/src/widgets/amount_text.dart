import 'package:design_system/src/theme/context_ext.dart';
import 'package:design_system/src/widgets/amount_spans.dart';
import 'package:material_ui/material_ui.dart';
import 'package:units/units.dart';

/// An amount written the way recipes write it, with fraction glyphs:
/// "1 ½ cups" (DESIGN_SYSTEM.md §5.4), or a range: "2–3 Tbsp".
///
/// The number comes from [quantity] through `QuantityFormat`. The unit word
/// is a user-facing string, so the app passes it already localized. Fraction
/// glyphs are drawn a little larger than the digits, so "¼" reads as well
/// as "1".
class const AmountText({
  /// How much: `Quantity(3, 2)` shows as "1 ½".
  required final Quantity quantity,

  /// The unit word, already localized and pluralized: "cups", "Tbsp".
  /// Null for a bare count, such as "2" eggs.
  final String? unit,

  /// The top of a range, or null for one amount. A range in one unit
  /// leaves [unit] null and names it once in [unitMax]: "2–3 cups". A
  /// range across units names both: "2 tsp–1 Tbsp".
  final Quantity? quantityMax,

  /// The unit word for [quantityMax].
  final String? unitMax,

  /// What a screen reader says instead of the text: "one and a half cups".
  /// Null lets it read the text as shown.
  final String? semanticsLabel,

  /// The style of the amount. Defaults to `context.appText.amount`, which
  /// keeps the surrounding size and adds weight and tabular figures.
  final TextStyle? style,
  super.key,
}) extends StatelessWidget {
  /// The text [AmountText] shows for [quantity] and [unit], with a
  /// non-breaking space between them (DESIGN_SYSTEM.md §11).
  static String textFor(Quantity quantity, String? unit) {
    final number = quantity.format();
    return unit == null ? number : '$number $unit';
  }

  /// The text [AmountText] shows for a range from [quantity] and [unit] to
  /// [quantityMax] and [unitMax], with an en dash between them.
  static String rangeTextFor(
    Quantity quantity,
    String? unit,
    Quantity quantityMax,
    String? unitMax,
  ) => '${textFor(quantity, unit)}–${textFor(quantityMax, unitMax)}';

  @override
  Widget build(BuildContext context) {
    final style = this.style ?? context.appText.amount;
    return Text.rich(
      TextSpan(
        children: amountSpans(switch (quantityMax) {
          null => textFor(quantity, unit),
          final max => rangeTextFor(quantity, unit, max, unitMax),
        }, style: DefaultTextStyle.of(context).style.merge(style)),
      ),
      semanticsLabel: semanticsLabel,
      style: style,
    );
  }
}
