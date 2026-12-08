import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sousvite/features/nutrition/application/nutrition_providers.dart';
import 'package:sousvite/features/nutrition/presentation/ingredient_sheet.dart';
import 'package:sousvite/l10n/l10n.dart';

part 'missing_nutrition_mark.g.dart';

/// "No nutrition · Fix" under an ingredient whose nutrition is missing, on
/// the recipe page (PRD 7.4). Opens the ingredient's sheet, which offers
/// to scan the package or search every food.
class const MissingNutritionMark({
  /// The recipe the line belongs to.
  required final RecipeId recipeId,

  /// The line with no nutrition.
  required final IngredientLineId lineId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final name = ref.watch(_lineNameProvider(recipeId, lineId)) ?? '';
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Semantics(
        button: true,
        label: l10n.nutrition_missingMarkLabel(name),
        excludeSemantics: true,
        child: PaddedInkWell(
          onTap: () =>
              showIngredientSheet(context, recipeId: recipeId, lineId: lineId),
          child: Text(
            l10n.nutrition_missingMark,
            style: context.textStyles.labelLarge?.copyWith(
              color: context.appColors.warning,
            ),
          ),
        ),
      ),
    );
  }
}

/// One line's ingredient name, else its text.
@riverpod
String? _lineName(Ref ref, RecipeId recipeId, IngredientLineId lineId) =>
    ref.watch(
      nutritionLinesProvider(recipeId).select(
        (lines) => lines.value
            ?.where((line) => line.id == lineId)
            .map((line) => line.name ?? line.rawText)
            .firstOrNull,
      ),
    );
