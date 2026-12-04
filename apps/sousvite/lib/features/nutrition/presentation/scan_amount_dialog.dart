import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:ingredient_parser/ingredient_parser.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite/app/services/nutrition_api.dart';
import 'package:sousvite/features/nutrition/application/generic_food_name.dart';
import 'package:sousvite/features/nutrition/application/nutrition_math.dart';
import 'package:sousvite/features/nutrition/application/scanned_food.dart';
import 'package:sousvite/features/nutrition/presentation/scanned_food_details.dart';
import 'package:sousvite/l10n/l10n.dart';

/// How much of a scanned product the recipe uses: what it weighs, and for
/// a new line, the line's text ("182 g High Protein Tofu"). `lineText` is
/// null for a line already in the recipe, which keeps its own text.
typedef ScanAmount = ({String? lineText, double grams});

/// Asks how much of [product] the recipe uses: the whole package, a number
/// of label servings, or an amount typed in (PRD 7.3). For a [line]
/// already in the recipe it also offers the line's own amount, and the
/// answer only weighs the match; a new line is named here too. Returns
/// null when the user cancels.
Future<ScanAmount?> showScanAmountDialog(
  BuildContext context, {
  required ScannedProduct product,
  IngredientLine? line,
}) => showDialog<ScanAmount>(
  context: context,
  builder: (_) => _ScanAmountDialog(product: product, line: line),
);

/// The ways to say how much was used.
enum _Choice() {
  asInRecipe,
  wholePackage,
  servings,
  typed,
}

class const _ScanAmountDialog({
  required final ScannedProduct product,
  required final IngredientLine? line,
}) extends StatefulWidget {
  @override
  State<_ScanAmountDialog> createState() => _ScanAmountDialogState();
}

class _ScanAmountDialogState() extends State<_ScanAmountDialog> {
  OnlineFood get _food => widget.product.food;

  late final double? _lineGrams = switch (widget.line) {
    final line? => _positive(
      estimateGrams(line, _food.portions, foodName: _food.food.name),
    ),
    null => null,
  };
  late final double? _packageGrams = _positive(widget.product.packageGrams);
  late final double? _servingGrams = labelServingGrams(_food);

  late _Choice _choice = _lineGrams != null
      ? .asInRecipe
      : _servingGrams != null
      ? .servings
      : .typed;
  int _servings = 1;
  late final _name = TextEditingController(text: genericFoodName(_food.food));
  final _typed = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _typed.dispose();
    super.dispose();
  }

  static double? _positive(double? grams) =>
      grams != null && grams > 0 ? grams : null;

  /// What the typed amount weighs, or null when it can't be weighed.
  double? get _typedGrams {
    final parsed = parseIngredientLine(_typed.text.trim());
    final quantity = parsed.quantity;
    if (quantity == null) return null;
    return _positive(
      amountGrams(
        Amount(quantity, parsed.unit),
        _food.portions,
        foodName: _food.food.name,
      ),
    );
  }

  /// What the chosen amount weighs, or null until it can be weighed.
  double? get _grams => switch (_choice) {
    .asInRecipe => _lineGrams,
    .wholePackage => _packageGrams,
    .servings => _servingGrams == null ? null : _servingGrams * _servings,
    .typed => _typedGrams,
  };

  /// The amount a new line starts with: grams, or what was typed.
  String _amountText(double grams) => switch (_choice) {
    .typed => _typed.text.trim(),
    _ => '${formatGrams(grams)} g',
  };

  String get _nameText => _name.text.trim();

  ScanAmount? get _answer {
    final grams = _grams;
    if (grams == null) return null;
    if (widget.line != null) return (lineText: null, grams: grams);
    if (_nameText.isEmpty) return null;
    return (lineText: '${_amountText(grams)} $_nameText', grams: grams);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final answer = _answer;
    final isNew = widget.line == null;
    final typedText = _typed.text.trim();
    return AlertDialog(
      title: Text(l10n.nutrition_howMuchTitle),
      scrollable: true,
      content: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.space3,
        children: [
          ScannedFoodDetails(product: widget.product),
          if (isNew)
            TextField(
              controller: _name,
              textCapitalization: .sentences,
              decoration: InputDecoration(
                labelText: l10n.nutrition_nameInRecipe,
              ),
              onChanged: (_) => setState(() {}),
            ),
          RadioGroup<_Choice>(
            groupValue: _choice,
            onChanged: (choice) => setState(() => _choice = choice ?? _choice),
            child: Column(
              mainAxisSize: .min,
              children: [
                if ((widget.line, _lineGrams) case (final line?, final grams?))
                  _Option(
                    value: .asInRecipe,
                    title: l10n.nutrition_amountAsInRecipe,
                    subtitle: l10n.nutrition_amountAsInRecipeDetail(
                      line.rawText,
                      formatGrams(grams),
                    ),
                  ),
                if (_packageGrams case final grams?)
                  _Option(
                    value: .wholePackage,
                    title: l10n.nutrition_wholePackage,
                    subtitle: l10n.nutrition_wholePackageDetail(
                      formatGrams(grams),
                    ),
                  ),
                if (_servingGrams case final grams?)
                  _Option(
                    value: .servings,
                    title: l10n.nutrition_servingSize,
                    subtitle: l10n.nutrition_servingDetail(formatGrams(grams)),
                    trailing: ServingStepper(
                      servings: Quantity(_servings),
                      unit: l10n.nutrition_servingsUnit(_servings),
                      decreaseLabel: l10n.nutrition_fewerServings,
                      increaseLabel: l10n.nutrition_moreServings,
                      onChanged: (servings) => setState(() {
                        _servings = servings.wholePart;
                        _choice = .servings;
                      }),
                    ),
                  ),
                _Option(value: .typed, title: l10n.nutrition_weightOrVolume),
              ],
            ),
          ),
          if (_choice == .typed)
            TextField(
              controller: _typed,
              autofocus: true,
              decoration: InputDecoration(
                hintText: l10n.nutrition_weightOrVolumeHint,
                errorText: typedText.isNotEmpty && answer == null
                    ? l10n.nutrition_cannotWeigh
                    : null,
              ),
              onChanged: (_) => setState(() {}),
            ),
          if (answer case (:final lineText, :final grams))
            Text(switch (lineText) {
              final text? => l10n.nutrition_addsLine(text),
              null => l10n.nutrition_countsGrams(formatGrams(grams)),
            }, style: context.textStyles.bodyMedium),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: answer == null
              ? null
              : () => Navigator.of(context).pop(answer),
          child: Text(
            isNew ? l10n.nutrition_addScanned : l10n.nutrition_useScanned,
          ),
        ),
      ],
    );
  }
}

/// One way to say how much, as a radio row.
class const _Option({
  required final _Choice value,
  required final String title,
  final String? subtitle,
  final Widget? trailing,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => RadioListTile<_Choice>(
    value: value,
    contentPadding: EdgeInsets.zero,
    title: Text(title),
    subtitle: subtitle == null ? null : Text(subtitle!),
    secondary: trailing,
  );
}
