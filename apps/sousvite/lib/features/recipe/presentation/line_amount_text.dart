import 'package:design_system/design_system.dart';
import 'package:sousvite/features/recipe/application/recipe_scale.dart';
import 'package:sousvite/l10n/l10n.dart';
import 'package:sousvite/shared/units/unit_words.dart';

/// [amount] as text for a hint under an ingredient line, "1 Tbsp" or, for
/// a range in one unit, naming the unit once: "1–2 Tbsp". [countWord] is
/// the line's count word, "slice", for an amount with no unit.
String lineAmountText(
  AppLocalizations l10n,
  LineAmount amount, {
  String? countWord,
}) {
  final (amount: from, :upTo) = amount;
  final unit = l10n.unitWord(from.unit, from.quantity, countWord: countWord);
  return upTo == null
      ? AmountText.textFor(from.quantity, unit)
      : AmountText.rangeTextFor(
          from.quantity,
          upTo.unit == from.unit ? null : unit,
          upTo.quantity,
          l10n.unitWord(upTo.unit, upTo.quantity, countWord: countWord),
        );
}
