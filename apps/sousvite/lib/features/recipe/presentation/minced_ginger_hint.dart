import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/recipe/application/recipe_scale.dart';
import 'package:sousvite/l10n/l10n.dart';
import 'package:sousvite/shared/units/unit_words.dart';

/// "About 1 Tbsp minced" under a line of ginger root counted in knobs,
/// inches, or inch-long pieces, so nobody has to guess how big a knob is.
/// Rebuilds only when that amount changes.
class const MincedGingerHint({
  /// The recipe the line belongs to.
  required final RecipeId recipeId,

  /// The line of ginger root.
  required final IngredientLineId lineId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final minced = ref.watch(mincedGingerProvider(recipeId, lineId));
    if (minced == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final (:amount, :upTo) = minced;
    final unit = l10n.unitWord(amount.unit, amount.quantity);
    // A range in one unit names it once: "1–2 Tbsp".
    final text = upTo == null
        ? AmountText.textFor(amount.quantity, unit)
        : AmountText.rangeTextFor(
            amount.quantity,
            upTo.unit == amount.unit ? null : unit,
            upTo.quantity,
            l10n.unitWord(upTo.unit, upTo.quantity),
          );
    return Text(
      l10n.recipe_mincedGinger(text),
      style: context.textStyles.labelLarge?.copyWith(
        color: context.colors.onSurfaceVariant,
      ),
    );
  }
}
