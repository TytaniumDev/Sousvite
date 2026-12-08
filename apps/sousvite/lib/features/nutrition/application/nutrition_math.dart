import 'package:domain/domain.dart';
import 'package:ingredient_parser/ingredient_parser.dart';
import 'package:nutrition/nutrition.dart' as nutrition;
import 'package:sousvite/features/nutrition/application/nutrient.dart';

/// Nutrient amounts for a whole batch or one serving.
typedef NutrientAmounts = Map<Nutrient, double>;

/// Adds up the nutrients of every matched line with `nutrition`'s
/// [nutrition.batchTotals], keeping the nutrients the app shows. Lines
/// without a match add nothing; the screen counts them separately so totals
/// are never silently low (PRD 7.4).
NutrientAmounts batchTotals(
  Iterable<NutritionMatch> matches,
  Map<FoodId, List<FoodNutrient>> nutrientsByFood,
) {
  final totals = nutrition.batchTotals([
    for (final match in matches)
      (
        grams: match.gramWeight,
        nutrients: nutrientsByFood[match.foodId] ?? const <FoodNutrient>[],
      ),
  ]);
  return _shown(totals);
}

/// The nutrients in [grams] of one food with these [nutrients] per 100 g,
/// such as one label serving of a scanned product.
NutrientAmounts nutrientsIn(double grams, List<FoodNutrient> nutrients) =>
    _shown(nutrition.batchTotals([(grams: grams, nutrients: nutrients)]));

/// The [totals], keyed by USDA nutrient number, that the app shows.
NutrientAmounts _shown(Map<String, double> totals) => {
  for (final MapEntry(:key, :value) in totals.entries)
    ?Nutrient.fromCode(key): value,
};

/// [batch] divided into [servings] equal servings.
NutrientAmounts perServing(NutrientAmounts batch, Quantity servings) =>
    nutrition.perServing(batch, servings);

/// How many grams [line] weighs as a food with these [portions] and
/// [foodName], from [nutrition.gramWeight]. A range, "2–3 Tbsp", weighs
/// its middle. A volume the portions don't cover uses the density of the
/// food, else of the line's ingredient. A count of containers, "1 can",
/// weighs the container's size when the line gives it, "1 (15 oz) can",
/// else a portion named for the container ("1 can", from
/// [packagePortion]) before any other count. Null when it can't be worked
/// out, so the user is asked for the weight instead of being shown a
/// guess.
double? estimateGrams(
  IngredientLine line,
  List<FoodPortion> portions, {
  String? foodName,
}) {
  final quantity = line.quantity;
  if (quantity == null) return null;
  final max = line.quantityMax;
  final count = max == null ? quantity : (quantity + max) / Quantity(2);
  final ingredientName = line.name ?? line.rawText;
  if (line.countWord != null) {
    if (parseIngredientLine(line.rawText).package case final package?) {
      final each = amountGrams(
        Amount(package.quantity, package.unit),
        portions,
        foodName: foodName,
        ingredientName: ingredientName,
      );
      if (each != null) return each * count.toDouble();
    }
  }
  return amountGrams(
    Amount(count, line.unit),
    _namedFirst(portions, line.countWord),
    foodName: foodName,
    ingredientName: ingredientName,
  );
}

/// Whether [after] gives a different amount than [before], so its
/// nutrition match has to be weighed again. A count's text counts too,
/// since it may give the container's size, "1 (15 oz) can".
bool amountChanged(IngredientLine before, IngredientLine after) =>
    _amountOf(before) != _amountOf(after);

Object _amountOf(IngredientLine line) => (
  line.quantity,
  line.quantityMax,
  line.unit,
  line.countWord,
  line.countWord == null ? null : line.rawText,
);

/// [portions] with the ones named for [countWord] ("1 can") first, so a
/// count of cans weighs a can rather than a label serving.
List<FoodPortion> _namedFirst(List<FoodPortion> portions, String? countWord) {
  if (countWord == null) return portions;
  final word = RegExp(
    '\\b${RegExp.escape(countWord)}s?\\b',
    caseSensitive: false,
  );
  return [
    ...portions.where((portion) => word.hasMatch(portion.description)),
    ...portions.where((portion) => !word.hasMatch(portion.description)),
  ];
}

/// The count words for a whole container, in the order the scan amount
/// dialog offers them.
const containerWords = [
  'can',
  'package',
  'jar',
  'block',
  'bag',
  'box',
  'bottle',
  'carton',
  'container',
  'packet',
  'tube',
];

/// The word for a package when the line names none.
const defaultContainerWord = 'package';

/// [countWord] when it names a whole container, "can", else null: "2
/// cloves" counts cloves, not packages.
String? containerWord(String? countWord) =>
    containerWords.contains(countWord) ? countWord : null;

/// A portion of [foodId] for one whole container, "1 can", weighing
/// [grams], so lines counting that container can be weighed. [word] is
/// the container's count word, "can".
FoodPortion packagePortion(
  FoodId foodId, {
  required String word,
  required double grams,
}) => FoodPortion(
  id: FoodPortionId('${foodId.value}#$word'),
  foodId: foodId,
  amount: Quantity.one,
  gramWeight: grams,
  description: '1 $word',
);

/// [portions] with [portion] in place of any portion with its
/// description, so a container's weight is remembered once.
List<FoodPortion> withPortion(
  List<FoodPortion> portions,
  FoodPortion portion,
) => [
  portion,
  for (final other in portions)
    if (other.description != portion.description) other,
];

/// How many grams [amount] of a food with these [portions] and [foodName]
/// weighs. A volume the portions don't cover uses the density of the food,
/// else of [ingredientName]. Null when it can't be worked out.
double? amountGrams(
  Amount amount,
  List<FoodPortion> portions, {
  String? foodName,
  String? ingredientName,
}) => nutrition.gramWeight(
  amount,
  portions: portions,
  density:
      (foodName == null ? null : nutrition.densityOf(foodName)) ??
      (ingredientName == null ? null : nutrition.densityOf(ingredientName)),
);
