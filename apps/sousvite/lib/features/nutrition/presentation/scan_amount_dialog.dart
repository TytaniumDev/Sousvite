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

/// How much of a scanned product the recipe uses: what it weighs, the
/// line's text ("182 g High Protein Tofu", "1 can Black Beans"), and what
/// the whole package weighs when known. `lineText` is null for a line
/// already in the recipe that keeps its own text; choosing the whole
/// package rewrites it to one container.
typedef ScanAmount = ({String? lineText, double grams, double? packageGrams});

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
  late final double? _knownPackageGrams = _positive(
    widget.product.packageGrams,
  );

  /// The container the whole package is, "can": the line's own when it
  /// counts one, else "package" until the user picks another.
  late String _container =
      containerWord(widget.line?.countWord) ?? defaultContainerWord;
  final _packageWeight = TextEditingController();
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
    _packageWeight.dispose();
    super.dispose();
  }

  static double? _positive(double? grams) =>
      grams != null && grams > 0 ? grams : null;

  /// What the whole package weighs: from the label data, else the weight
  /// the user typed from the label.
  double? get _packageGrams => _knownPackageGrams ?? _gramsOf(_packageWeight);

  /// What the typed amount weighs, or null when it can't be weighed.
  double? get _typedGrams => _gramsOf(_typed);

  /// What the amount typed in [field] weighs, or null when it can't be
  /// weighed.
  double? _gramsOf(TextEditingController field) {
    final parsed = parseIngredientLine(field.text.trim());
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

  /// The amount a new line starts with: grams, one container, or what was
  /// typed.
  String _amountText(double grams) => switch (_choice) {
    .typed => _typed.text.trim(),
    .wholePackage => '1 $_container',
    _ => '${formatGrams(grams)} g',
  };

  String get _nameText => _name.text.trim();

  ScanAmount? get _answer {
    final grams = _grams;
    if (grams == null) return null;
    final packageGrams = _packageGrams;
    if (widget.line case final line?) {
      return (
        lineText: _choice == .wholePackage ? _wholePackageLine(line) : null,
        grams: grams,
        packageGrams: packageGrams,
      );
    }
    if (_nameText.isEmpty) return null;
    return (
      lineText: '${_amountText(grams)} $_nameText',
      grams: grams,
      packageGrams: packageGrams,
    );
  }

  /// [line] rewritten to one whole container: "1 can black beans,
  /// drained".
  String _wholePackageLine(IngredientLine line) => [
    '1 $_container ${line.name ?? line.rawText}',
    ?line.preparation,
  ].join(', ');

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
                _Option(
                  value: .wholePackage,
                  title: l10n.nutrition_wholePackage,
                  subtitle: switch (_knownPackageGrams) {
                    final grams? => l10n.nutrition_wholePackageDetail(
                      formatGrams(grams),
                    ),
                    null => l10n.nutrition_wholePackageUnknown,
                  },
                ),
                if (_servingGrams case final grams?)
                  _Option(
                    value: .servings,
                    title: l10n.nutrition_servingSize,
                    subtitle: l10n.nutrition_servingDetail(formatGrams(grams)),
                  ),
                _Option(value: .typed, title: l10n.nutrition_weightOrVolume),
              ],
            ),
          ),
          // Under the choices, so a narrow dialog keeps its titles whole.
          if (_choice == .servings)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ServingStepper(
                servings: Quantity(_servings),
                unit: l10n.nutrition_servingsUnit(_servings),
                decreaseLabel: l10n.nutrition_fewerServings,
                increaseLabel: l10n.nutrition_moreServings,
                onChanged: (servings) =>
                    setState(() => _servings = servings.wholePart),
              ),
            ),
          if (_choice == .wholePackage)
            _WholePackage(
              container: _container,
              onContainerChanged: (word) => setState(() => _container = word),
              weight: _knownPackageGrams == null ? _packageWeight : null,
              onWeightChanged: () => setState(() {}),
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
          if (answer case (:final lineText, :final grams, packageGrams: _))
            Text(switch ((lineText, isNew)) {
              (final text?, true) => l10n.nutrition_addsLine(text),
              (final text?, false) => l10n.nutrition_changesLine(
                text,
                formatGrams(grams),
              ),
              _ => l10n.nutrition_countsGrams(formatGrams(grams)),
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
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => RadioListTile<_Choice>(
    value: value,
    contentPadding: EdgeInsets.zero,
    title: Text(title),
    subtitle: subtitle == null ? null : Text(subtitle!),
  );
}

/// Under "Whole package": what the container is called, "can", and, when
/// the label data doesn't say, a field for the weight printed on it.
class const _WholePackage({
  required final String container,
  required final ValueChanged<String> onContainerChanged,
  required final TextEditingController? weight,
  required final VoidCallback onWeightChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final weight = this.weight;
    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.space3,
      children: [
        if (weight != null)
          TextField(
            controller: weight,
            autofocus: true,
            decoration: InputDecoration(
              labelText: l10n.nutrition_packageWeight,
              hintText: l10n.nutrition_packageWeightHint,
            ),
            onChanged: (_) => onWeightChanged(),
          ),
        Semantics(
          label: l10n.nutrition_containerLabel,
          child: Wrap(
            spacing: AppSpacing.space2,
            runSpacing: AppSpacing.space2,
            children: [
              for (final word in containerWords)
                ChoiceChip(
                  label: Text(word),
                  selected: word == container,
                  onSelected: (_) => onContainerChanged(word),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
