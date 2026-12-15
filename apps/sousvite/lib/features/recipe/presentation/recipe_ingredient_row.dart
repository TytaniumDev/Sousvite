import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ingredient_parser/ingredient_parser.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/features/nutrition/nutrition.dart';
import 'package:sousvite/features/recipe/application/jarred_garlic.dart';
import 'package:sousvite/features/recipe/application/minced_ginger.dart';
import 'package:sousvite/features/recipe/application/recipe_data.dart';
import 'package:sousvite/features/recipe/application/recipe_scale.dart';
import 'package:sousvite/features/recipe/presentation/minced_ginger_hint.dart';
import 'package:sousvite/features/recipe/presentation/per_serving_hint.dart';
import 'package:sousvite/features/settings/settings.dart';
import 'package:sousvite/l10n/l10n.dart';
import 'package:sousvite/shared/units/unit_words.dart';

/// One ingredient line, scaled and in the chosen units. Rebuilds only
/// when this line or its shown amount changes.
///
/// Cooking mode sets [onChanged] to check lines off, and a [guide] with
/// the measuring tools for the amount.
///
/// A garlic clove amount can be tapped to show it as jarred garlic, and
/// back, in every recipe. Ginger root in knobs or inches says under the
/// name how much minced ginger it makes, and a line written per serving
/// how much one serving takes. With [opensSheet], tapping the
/// rest of the row opens the ingredient's sheet.
class const RecipeIngredientRow({
  /// The recipe the line belongs to.
  required final RecipeId recipeId,

  /// The line to show.
  required final IngredientLineId lineId,

  /// Whether the line is checked off. Shown when [onChanged] is set.
  final bool checked = false,

  /// Called with the new value when the row is tapped. Null for a
  /// read-only row.
  final ValueChanged<bool>? onChanged,

  /// Shown under the name, such as a `MeasuringGuide`, after how much
  /// minced ginger a ginger root line makes. Null shows nothing.
  final Widget? guide,

  /// Shown at the end of the row, such as the prep the line needs.
  final String? note,

  /// Whether to show "No nutrition · Fix" under the line while its
  /// nutrition is missing, as the recipe page does. A [guide] takes its
  /// place.
  final bool showMissingNutrition = false,

  /// Whether to show how the line is prepared, "finely chopped". The Prep
  /// group leaves it out, since its [note] says what to do.
  final bool showPreparation = true,

  /// Whether tapping the row opens the ingredient's sheet, to edit it and
  /// see its nutrition, as on the recipe page. Not with [onChanged].
  final bool opensSheet = false,

  /// The style of the name, or null for `IngredientRow`'s default. Cooking
  /// mode passes a smaller one.
  final TextStyle? style,

  /// The style of the amount, or null for `IngredientRow`'s default.
  final TextStyle? amountStyle,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = ref.watch(
      ingredientLineProvider(recipeId, lineId).select(
        (line) => line == null
            ? null
            : (
                name: line.name ?? line.rawText,
                preparation: line.preparation,
                countWord: line.countWord,
                garlic: isGarlicCloves(
                  name: line.name ?? line.rawText,
                  unit: line.unit,
                  countWord: line.countWord,
                ),
                ginger:
                    gingerRootInches(
                      name: line.name ?? line.rawText,
                      unit: line.unit,
                      countWord: line.countWord,
                    ) !=
                    null,
                perServing: isPerServing(line.rawText),
              ),
      ),
    );
    if (text == null) return const SizedBox.shrink();
    final missingNutrition =
        this.guide == null &&
            showMissingNutrition &&
            ref.watch(isLineUnmatchedProvider(recipeId, lineId))
        ? MissingNutritionMark(recipeId: recipeId, lineId: lineId)
        : null;
    // How much one serving takes, and how much ginger root makes minced,
    // come above any other guide.
    final guides = [
      if (text.perServing) PerServingHint(recipeId: recipeId, lineId: lineId),
      if (text.ginger) MincedGingerHint(recipeId: recipeId, lineId: lineId),
      ?(this.guide ?? missingNutrition),
    ];
    final guide = switch (guides) {
      [] => null,
      [final only] => only,
      _ => Column(
        crossAxisAlignment: .start,
        spacing: AppSpacing.space1,
        children: guides,
      ),
    };
    final shown = ref.watch(lineAmountProvider(recipeId, lineId));
    final l10n = context.l10n;
    final amount = shown?.amount;
    final upTo = shown?.upTo;

    final preparation = showPreparation ? text.preparation : null;
    // A range shows in the amount column: "2–3 cups", or "2 tsp–1 Tbsp"
    // once scaling or converting moves its ends into different units.
    if (amount != null && upTo != null) {
      final sameUnit = amount.unit == upTo.unit;
      return IngredientRow(
        name: text.name,
        quantity: amount.quantity,
        unit: sameUnit
            ? null
            : l10n.unitWord(
                amount.unit,
                amount.quantity,
                countWord: text.countWord,
              ),
        quantityMax: upTo.quantity,
        unitMax: l10n.unitWord(
          upTo.unit,
          upTo.quantity,
          countWord: text.countWord,
        ),
        preparation: preparation,
        note: note,
        checked: checked,
        onChanged: onChanged,
        onTap: _onTap(context),
        guide: guide,
        style: style,
        amountStyle: amountStyle,
      );
    }
    // Only a garlic clove amount watches the jarred garlic setting, and
    // tapping it flips the setting for every recipe.
    final jarred = text.garlic && amount != null
        ? ref.watch(jarredGarlicControllerProvider)
        : null;
    return IngredientRow(
      name: text.name,
      quantity: amount?.quantity,
      unit: amount == null
          ? null
          : l10n.unitWord(
              amount.unit,
              amount.quantity,
              countWord: text.countWord,
            ),
      preparation: preparation,
      note: note,
      checked: checked,
      onChanged: onChanged,
      onTap: _onTap(context),
      guide: guide,
      style: style,
      amountStyle: amountStyle,
      onAmountTap: jarred == null
          ? null
          : () => ref.read(jarredGarlicControllerProvider.notifier).toggle(),
      amountTapLabel: switch (jarred) {
        null => null,
        true => l10n.recipe_showGarlicCloves,
        false => l10n.recipe_showJarredGarlic,
      },
    );
  }

  VoidCallback? _onTap(BuildContext context) => opensSheet
      ? () => showIngredientSheet(context, recipeId: recipeId, lineId: lineId)
      : null;
}
