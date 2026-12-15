import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ingredient_parser/ingredient_parser.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipe_import/recipe_import.dart';
import 'package:sousvite/features/nutrition/application/ingredient_edits.dart';
import 'package:sousvite/features/nutrition/application/nutrient.dart';
import 'package:sousvite/features/nutrition/application/nutrition_math.dart';
import 'package:sousvite/features/nutrition/application/nutrition_providers.dart';
import 'package:sousvite/features/nutrition/application/scanned_food.dart';
import 'package:sousvite/features/nutrition/presentation/change_match_sheet.dart';
import 'package:sousvite/features/nutrition/presentation/nutrition_words.dart';
import 'package:sousvite/features/nutrition/presentation/scan_amount_dialog.dart';
import 'package:sousvite/features/nutrition/presentation/scan_food_dialog.dart';
import 'package:sousvite/l10n/l10n.dart';
import 'package:sousvite/shared/units/unit_words.dart';
import 'package:sousvite/shared/widgets/async_value_view.dart';

/// Opens one ingredient line from the recipe page: its amount, unit, name
/// and preparation to edit, the food its nutrition comes from with that
/// nutrition for the amount, and ways to change the food or scan the
/// package (PRD 7.4). Edits are saved with Save; a new food is saved at
/// once.
Future<void> showIngredientSheet(
  BuildContext context, {
  required RecipeId recipeId,
  required IngredientLineId lineId,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder: (_) => _IngredientSheet(recipeId: recipeId, lineId: lineId),
);

/// A unit for the unit picker: a measuring unit, a count word such as
/// "can", or neither for a bare count ("2 eggs").
typedef _UnitChoice = ({Unit? unit, String? countWord});

/// The units the picker offers: no unit, the common weights and volumes,
/// containers, then the rest.
final List<_UnitChoice> _unitChoices = List.unmodifiable(<_UnitChoice>[
  (unit: null, countWord: null),
  for (final unit in const [
    Unit.gram,
    Unit.kilogram,
    Unit.ounce,
    Unit.pound,
    Unit.teaspoon,
    Unit.tablespoon,
    Unit.cup,
    Unit.fluidOunce,
    Unit.milliliter,
    Unit.liter,
  ])
    (unit: unit, countWord: null),
  for (final String word in containerWords) (unit: null, countWord: word),
  for (final unit in const [
    Unit.pinch,
    Unit.piece,
    Unit.pint,
    Unit.quart,
    Unit.gallon,
  ])
    (unit: unit, countWord: null),
]);

/// Waits for the line and the recipe's servings, then shows its form.
class const _IngredientSheet({
  required final RecipeId recipeId,
  required final IngredientLineId lineId,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncValueView(
    value: ref.watch(
      nutritionLinesProvider(recipeId).select(
        (lines) => lines.whenData(
          (lines) => lines.where((line) => line.id == lineId).firstOrNull,
        ),
      ),
    ),
    data: (line) => line == null
        ? const SizedBox.shrink()
        : AsyncValueView(
            value: ref.watch(recipeYieldProvider(recipeId)),
            data: (servings) => _LineForm(
              recipeId: recipeId,
              line: line,
              servings: servings ?? Quantity.one,
            ),
          ),
  );
}

class const _LineForm({
  required final RecipeId recipeId,
  required final IngredientLine line,

  /// How many servings the recipe makes, which an amount per serving is
  /// multiplied by.
  required final Quantity servings,
}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<_LineForm> createState() => _LineFormState();
}

class _LineFormState() extends ConsumerState<_LineForm> {
  /// The line as saved, which the fields started from.
  late IngredientLine? _saved = widget.line;
  final _amount = TextEditingController();
  final _name = TextEditingController();
  final _preparation = TextEditingController();
  final _weight = TextEditingController();
  _UnitChoice _unit = (unit: null, countWord: null);

  /// Whether the amount typed is for one serving.
  bool _perServing = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _reset();
  }

  @override
  void dispose() {
    _amount.dispose();
    _name.dispose();
    _preparation.dispose();
    _weight.dispose();
    super.dispose();
  }

  /// Fills the fields from the line as saved.
  void _reset() {
    final line = _saved;
    _amount.text = _initialAmount;
    _name.text = line?.name ?? line?.rawText ?? '';
    _preparation.text = line?.preparation ?? '';
    _weight.clear();
    _unit = (unit: line?.unit, countWord: line?.countWord);
    _perServing = _savedPerServing;
  }

  /// Whether the line as saved gives its amount per serving.
  bool get _savedPerServing => isPerServing(_saved?.rawText ?? '');

  /// What the amount is multiplied by for the whole recipe.
  Quantity get _times => _perServing ? widget.servings : Quantity.one;

  /// The saved amount, as typed: per serving for a line written that way.
  String get _initialAmount {
    final line = _saved;
    final quantity = line?.quantity;
    if (line == null || quantity == null) return '';
    final per = _savedPerServing ? widget.servings : Quantity.one;
    return switch (line.quantityMax) {
      final max? => '${(quantity / per).format()}–${(max / per).format()}',
      null => (quantity / per).format(),
    };
  }

  /// The amount typed, or null when it isn't a number ("1 ½", "2–3").
  ({Quantity? quantity, Quantity? quantityMax})? get _typedAmount {
    final text = _amount.text.trim();
    if (text.isEmpty) return (quantity: null, quantityMax: null);
    final parsed = parseIngredientLine(text);
    if (parsed.quantity == null ||
        parsed.name != null ||
        parsed.unit != null ||
        parsed.countWord != null) {
      return null;
    }
    return (quantity: parsed.quantity, quantityMax: parsed.quantityMax);
  }

  /// Whether any field differs from the line as saved.
  bool get _edited {
    final line = _saved;
    return _amount.text.trim() != _initialAmount ||
        _name.text.trim() != (line?.name ?? line?.rawText ?? '') ||
        _preparation.text.trim() != (line?.preparation ?? '') ||
        _unit != (unit: line?.unit, countWord: line?.countWord) ||
        _perServing != _savedPerServing;
  }

  /// The line as the fields give it, or null while the amount isn't a
  /// number or the name is empty. The line as saved while nothing changed.
  IngredientLine? get _draft {
    final saved = _saved;
    if (saved == null || !_edited) return saved;
    final amount = _typedAmount;
    final name = _name.text.trim();
    if (amount == null || name.isEmpty) return null;
    final quantity = amount.quantity;
    final unit = quantity == null ? null : _unit.unit;
    final countWord = quantity == null ? null : _unit.countWord;
    final preparation = _preparation.text.trim();
    final unitWord = quantity == null
        ? null
        : context.l10n.unitWord(
            unit,
            amount.quantityMax ?? quantity,
            countWord: countWord,
          );
    final words = [
      if (quantity != null) _amount.text.trim(),
      ?unitWord,
      name,
      if (quantity != null && _perServing) perServingWords,
    ].join(' ');
    final max = amount.quantityMax;
    return saved.copyWith(
      rawText: preparation.isEmpty ? words : '$words, $preparation',
      quantity: quantity == null ? null : quantity * _times,
      quantityMax: max == null ? null : max * _times,
      unit: unit,
      countWord: countWord,
      name: name,
      preparation: preparation.isEmpty ? null : preparation,
    );
  }

  /// What the user typed the amount weighs, in grams, or null.
  double? get _typedGrams {
    final parsed = parseIngredientLine(_weight.text.trim());
    final quantity = parsed.quantity;
    if (quantity == null || parsed.name != null) return null;
    final grams = switch (parsed.unit) {
      null => quantity.toDouble(),
      final unit when unit.dimension == .mass => Amount(
        quantity,
        unit,
      ).approximateValueIn(Unit.gram),
      _ => null,
    };
    return grams != null && grams > 0 ? grams : null;
  }

  NutritionMatch? get _match => ref
      .read(nutritionMatchesProvider(widget.recipeId))
      .value?[widget.line.id];

  /// Saves the fields, keeping the match in step. Returns whether there
  /// was a valid line to save.
  Future<bool> _commit() async {
    final saved = _saved;
    final draft = _draft;
    if (saved == null || draft == null) return false;
    await ref
        .read(ingredientEditsProvider)
        .saveLine(saved, draft, match: _match, grams: _typedGrams);
    _saved = draft;
    if (mounted) setState(_reset);
    return true;
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final saved = await _commit();
    if (!mounted) return;
    setState(() => _saving = false);
    if (saved) Navigator.of(context).pop();
  }

  Future<void> _changeFood() async {
    if (!await _commit() || !mounted) return;
    await showChangeMatchSheet(
      context,
      recipeId: widget.recipeId,
      lineId: widget.line.id,
    );
  }

  Future<void> _scan() async {
    final saved = _saved;
    final line = _draft;
    if (saved == null || line == null) return;
    final product = await showScanFoodDialog(context);
    if (product == null || !mounted) return;
    final amount = await showScanAmountDialog(
      context,
      product: product,
      line: line,
    );
    if (amount == null) return;
    final scanned = switch (amount.lineText) {
      final text? => withParsedParts(
        line.copyWith(rawText: text),
        parseIngredientLine(text),
        servings: widget.servings,
      ),
      null => line,
    };
    await ref
        .read(ingredientEditsProvider)
        .saveScan(
          saved,
          scanned,
          product.withPackageGrams(amount.packageGrams),
          grams: amount.grams,
          current: _match,
        );
    _saved = scanned;
    if (mounted) setState(_reset);
  }

  /// What [after] weighs for its [match]: the match's own weight while
  /// the amount is as in [before], so a weight the user gave is kept, else
  /// the new amount weighed with the food's portions. `grams` is null
  /// while the portions load (`loading`) or when the new amount can't be
  /// weighed, so the user is asked.
  ({double? grams, bool loading}) _weigh(
    NutritionMatch match,
    IngredientLine before,
    IngredientLine after,
  ) {
    if (!amountChanged(before, after)) {
      return (grams: match.gramWeight, loading: false);
    }
    final portions = ref.watch(foodPortionsProvider(match.foodId)).value;
    final name = ref.watch(
      nutritionFoodProvider(match.foodId).select((food) => food.value?.name),
    );
    if (portions == null) return (grams: null, loading: true);
    return (
      grams: estimateGrams(after, portions, foodName: name),
      loading: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final saved = _saved;
    if (saved == null) return const SizedBox.shrink();
    final draft = _draft;
    final amount = _typedAmount;
    final match = ref.watch(
      nutritionMatchesProvider(widget.recipeId)
          .select((matches) => matches.value?[widget.line.id]),
    );
    final weighing = switch ((match, draft)) {
      (final match?, final draft?) => _weigh(match, saved, draft),
      _ => (grams: null, loading: false),
    };
    final weighed = weighing.grams;
    // A line with no amount can't be weighed, and saving it leaves it
    // flagged instead.
    final needsWeight =
        match != null &&
        draft?.quantity != null &&
        weighed == null &&
        !weighing.loading;
    final canSave =
        !_saving &&
        draft != null &&
        (_edited || _typedGrams != null) &&
        (!needsWeight || _typedGrams != null);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: FadingEdges(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.space4,
            0,
            AppSpacing.space4,
            AppSpacing.space4,
          ),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.space3,
            children: [
              Text(
                draft?.name ?? saved.name ?? saved.rawText,
                style: context.textStyles.titleLarge,
              ),
              Row(
                crossAxisAlignment: .start,
                spacing: AppSpacing.space3,
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _amount,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: l10n.nutrition_sheetAmount,
                        hintText: l10n.nutrition_sheetAmountHint,
                        errorText: amount == null
                            ? l10n.nutrition_sheetAmountInvalid
                            : null,
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: _UnitPicker(
                      // The picker starts from its value, so a scan that
                      // changes the unit starts a new one.
                      key: ValueKey(_unit),
                      value: _unit,
                      onChanged: (unit) => setState(() => _unit = unit),
                    ),
                  ),
                ],
              ),
              _AmountFor(
                perServing: _perServing,
                onChanged: (perServing) =>
                    setState(() => _perServing = perServing),
              ),
              if (needsWeight)
                TextField(
                  controller: _weight,
                  autofocus: true,
                  decoration: InputDecoration(
                    // The weight is for the whole recipe, so an amount per
                    // serving asks about all of it.
                    labelText: l10n.nutrition_sheetWeighs(
                      [
                        if (_perServing)
                          draft?.quantity?.format() ?? ''
                        else
                          _amount.text.trim(),
                        ?l10n.unitWord(
                          _unit.unit,
                          (_perServing ? draft?.quantity : amount?.quantity) ??
                              Quantity.one,
                          countWord: _unit.countWord,
                        ),
                      ].join(' '),
                    ),
                    hintText: l10n.nutrition_packageWeightHint,
                    helperText: l10n.nutrition_sheetWeighsHelp,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              TextField(
                controller: _name,
                textCapitalization: .sentences,
                decoration: InputDecoration(
                  labelText: l10n.nutrition_sheetName,
                  errorText: _name.text.trim().isEmpty
                      ? l10n.nutrition_sheetNameRequired
                      : null,
                ),
                onChanged: (_) => setState(() {}),
              ),
              TextField(
                controller: _preparation,
                decoration: InputDecoration(
                  labelText: l10n.nutrition_sheetPreparation,
                  hintText: l10n.nutrition_sheetPreparationHint,
                ),
                onChanged: (_) => setState(() {}),
              ),
              Text(
                l10n.nutrition_sheetNutrition,
                style: context.textStyles.titleSmall,
              ),
              switch (match) {
                final match? => _MatchedFood(
                  match: match,
                  grams: _typedGrams ?? weighed,
                  onChangeFood: _changeFood,
                  onScan: draft == null ? null : _scan,
                ),
                null => _Unmatched(
                  onScan: draft == null ? null : _scan,
                  onSearch: draft == null ? null : _changeFood,
                ),
              },
              Row(
                mainAxisAlignment: .end,
                spacing: AppSpacing.space2,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      MaterialLocalizations.of(context).cancelButtonLabel,
                    ),
                  ),
                  FilledButton(
                    onPressed: canSave ? _save : null,
                    child: Text(l10n.nutrition_sheetSave),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Whether the amount is for the whole recipe or for one serving, which
/// the recipe needs once for each of its servings.
class const _AmountFor({
  required final bool perServing,
  required final ValueChanged<bool> onChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SegmentedButton<bool>(
      segments: [
        ButtonSegment(value: false, label: Text(l10n.nutrition_sheetPerRecipe)),
        ButtonSegment(value: true, label: Text(l10n.nutrition_sheetPerServing)),
      ],
      selected: {perServing},
      onSelectionChanged: (selected) => onChanged(selected.single),
    );
  }
}

/// The unit picker: no unit, measuring units, and containers, each named
/// as after one ("can"). A count word the list doesn't have, such as
/// "clove", is offered too while the line uses it.
class const _UnitPicker({
  required final _UnitChoice value,
  required final ValueChanged<_UnitChoice> onChanged,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final choices = [..._unitChoices, if (!_unitChoices.contains(value)) value];
    return DropdownButtonFormField<_UnitChoice>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: l10n.nutrition_sheetUnit),
      items: [
        for (final choice in choices)
          DropdownMenuItem(
            value: choice,
            child: Text(
              l10n.unitWord(
                    choice.unit,
                    Quantity.one,
                    countWord: choice.countWord,
                  ) ??
                  l10n.nutrition_sheetNoUnit,
            ),
          ),
      ],
      onChanged: (choice) {
        if (choice != null) onChanged(choice);
      },
    );
  }
}

/// The food the line is matched to, where its nutrition comes from, and
/// the nutrition in [grams], with buttons to change the food or scan the
/// package.
class const _MatchedFood({
  required final NutritionMatch match,
  required final double? grams,
  required final VoidCallback onChangeFood,
  required final VoidCallback? onScan,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final food = ref.watch(nutritionFoodProvider(match.foodId)).value;
    final nutrients = ref.watch(foodNutrientsProvider(match.foodId)).value;
    final status = matchStatusOf(match);
    final grams = this.grams;
    final muted = context.textStyles.bodyMedium?.copyWith(
      color: context.colors.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.space2,
      children: [
        MergeSemantics(
          child: Column(
            crossAxisAlignment: .start,
            spacing: AppSpacing.space1,
            children: [
              Text(food?.name ?? '', style: context.textStyles.titleSmall),
              Wrap(
                crossAxisAlignment: .center,
                spacing: AppSpacing.space2,
                runSpacing: AppSpacing.space1,
                children: [
                  if (food?.brand case final brand?) Text(brand, style: muted),
                  MatchStatusChip(
                    status: status,
                    label: l10n.matchStatus(status),
                  ),
                ],
              ),
              if (grams != null && nutrients != null)
                Text(
                  l10n.nutrition_sheetCounts(
                    NutrientPrecision.grams.format(grams),
                    _nutrition(l10n, nutrientsIn(grams, nutrients)),
                  ),
                  style: muted,
                ),
            ],
          ),
        ),
        Wrap(
          spacing: AppSpacing.space2,
          children: [
            OutlinedButton.icon(
              icon: const Icon(Symbols.swap_horiz_rounded),
              label: Text(l10n.nutrition_sheetChangeFood),
              onPressed: onChangeFood,
            ),
            OutlinedButton.icon(
              icon: const Icon(Symbols.barcode_scanner_rounded),
              label: Text(l10n.nutrition_scanPackage),
              onPressed: onScan,
            ),
          ],
        ),
      ],
    );
  }

  static String _nutrition(AppLocalizations l10n, NutrientAmounts amounts) {
    String grams(Nutrient nutrient) =>
        NutrientPrecision.grams.format(amounts[nutrient] ?? 0);
    return l10n.nutrition_scannedNutrition(
      NutrientPrecision.whole.format(amounts[Nutrient.calories] ?? 0),
      grams(.protein),
      grams(.carbs),
      grams(.fat),
    );
  }
}

/// A line with no nutrition: says so, and offers to search every food,
/// first since most ingredients are plain foods such as an avocado, or to
/// scan the package.
class const _Unmatched({
  required final VoidCallback? onScan,
  required final VoidCallback? onSearch,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.space2,
      children: [
        Text(
          l10n.nutrition_notCounted,
          style: context.textStyles.bodyMedium?.copyWith(
            color: context.appColors.warning,
          ),
        ),
        Wrap(
          spacing: AppSpacing.space2,
          children: [
            FilledButton.icon(
              icon: const Icon(Symbols.search_rounded),
              label: Text(l10n.nutrition_searchAllFoods),
              onPressed: onSearch,
            ),
            OutlinedButton.icon(
              icon: const Icon(Symbols.barcode_scanner_rounded),
              label: Text(l10n.nutrition_scanPackage),
              onPressed: onScan,
            ),
          ],
        ),
      ],
    );
  }
}
