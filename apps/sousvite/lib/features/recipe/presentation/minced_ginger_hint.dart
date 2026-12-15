import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/recipe/application/recipe_scale.dart';
import 'package:sousvite/features/recipe/presentation/line_amount_text.dart';
import 'package:sousvite/l10n/l10n.dart';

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
    return Text(
      l10n.recipe_mincedGinger(lineAmountText(l10n, minced)),
      style: context.textStyles.labelLarge?.copyWith(
        color: context.colors.onSurfaceVariant,
      ),
    );
  }
}
