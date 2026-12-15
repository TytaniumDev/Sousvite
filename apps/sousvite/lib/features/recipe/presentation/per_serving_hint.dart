import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/recipe/application/recipe_data.dart';
import 'package:sousvite/features/recipe/application/recipe_scale.dart';
import 'package:sousvite/features/recipe/presentation/line_amount_text.dart';
import 'package:sousvite/l10n/l10n.dart';

/// "4 slices per serving" under a line written per serving, whose amount
/// beside it is for the whole batch. Rebuilds only when that amount
/// changes.
class const PerServingHint({
  /// The recipe the line belongs to.
  required final RecipeId recipeId,

  /// The line written per serving.
  required final IngredientLineId lineId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final amount = ref.watch(perServingAmountProvider(recipeId, lineId));
    if (amount == null) return const SizedBox.shrink();
    final countWord = ref.watch(
      ingredientLineProvider(recipeId, lineId).select((l) => l?.countWord),
    );
    final l10n = context.l10n;
    return Text(
      l10n.recipe_perServing(
        lineAmountText(l10n, amount, countWord: countWord),
      ),
      style: context.textStyles.labelLarge?.copyWith(
        color: context.colors.onSurfaceVariant,
      ),
    );
  }
}
