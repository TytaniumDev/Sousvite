import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sousvite/features/nutrition/application/food_choice.dart';
import 'package:sousvite/features/nutrition/application/nutrition_actions.dart';
import 'package:sousvite/features/nutrition/application/nutrition_providers.dart';
import 'package:sousvite/features/nutrition/presentation/change_match_sheet.dart';
import 'package:sousvite/features/nutrition/presentation/scan_amount_dialog.dart';
import 'package:sousvite/features/nutrition/presentation/scan_food_dialog.dart';
import 'package:sousvite/l10n/l10n.dart';

part 'fix_nutrition_dialog.g.dart';

/// "No nutrition · Fix" under an ingredient whose nutrition is missing, on
/// the recipe page (PRD 7.4). Opens [showFixNutritionDialog].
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
          onTap: () => showFixNutritionDialog(
            context,
            recipeId: recipeId,
            lineId: lineId,
          ),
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

/// Fixes one ingredient's missing nutrition: scan the package used for
/// it, or search every food (PRD 7.3, 7.4).
Future<void> showFixNutritionDialog(
  BuildContext context, {
  required RecipeId recipeId,
  required IngredientLineId lineId,
}) async {
  final fix = await showDialog<_Fix>(
    context: context,
    builder: (_) => _FixNutritionDialog(recipeId: recipeId, lineId: lineId),
  );
  if (fix == null || !context.mounted) return;
  switch (fix) {
    case .scan:
      await _scanPackage(context, recipeId: recipeId, lineId: lineId);
    case .search:
      await showChangeMatchSheet(context, recipeId: recipeId, lineId: lineId);
  }
}

/// Scans the package used for [lineId], asks how much of it the line
/// uses, and matches the line to it.
Future<void> _scanPackage(
  BuildContext context, {
  required RecipeId recipeId,
  required IngredientLineId lineId,
}) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final product = await showScanFoodDialog(context);
  if (product == null || !context.mounted) return;
  final line = container
      .read(nutritionLinesProvider(recipeId))
      .value
      ?.where((line) => line.id == lineId)
      .firstOrNull;
  if (line == null) return;
  final amount = await showScanAmountDialog(
    context,
    product: product,
    line: line,
  );
  if (amount == null) return;
  await container
      .read(nutritionActionsProvider)
      .chooseFood(
        line,
        OnlineFoodChoice(product.food),
        gramWeight: amount.grams,
        current: container
            .read(nutritionMatchesProvider(recipeId))
            .value?[lineId],
      );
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

/// What the user picked in the fix dialog.
enum _Fix() {
  scan,
  search,
}

class const _FixNutritionDialog({
  required final RecipeId recipeId,
  required final IngredientLineId lineId,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final name = ref.watch(_lineNameProvider(recipeId, lineId));
    return AlertDialog(
      title: Text(name ?? ''),
      content: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.space3,
        children: [
          Text(
            l10n.nutrition_notCounted,
            style: context.textStyles.bodyMedium?.copyWith(
              color: context.appColors.warning,
            ),
          ),
          FilledButton.icon(
            icon: const Icon(Symbols.barcode_scanner_rounded),
            label: Text(l10n.nutrition_scanPackage),
            onPressed: () => Navigator.of(context).pop(_Fix.scan),
          ),
          OutlinedButton.icon(
            icon: const Icon(Symbols.search_rounded),
            label: Text(l10n.nutrition_searchAllFoods),
            onPressed: () => Navigator.of(context).pop(_Fix.search),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).closeButtonLabel),
        ),
      ],
    );
  }
}
