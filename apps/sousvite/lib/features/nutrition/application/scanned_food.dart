import 'package:sousvite/app/services/nutrition_api.dart';
import 'package:sousvite/features/nutrition/application/generic_food_name.dart';

/// The ingredient line a [food] scanned from its package starts as: one
/// label serving in grams before its generic name (`genericFoodName`), as
/// in "32 g Creamy Peanut Butter", or the name alone when the label gives
/// no serving in grams.
String scannedLineText(OnlineFood food) {
  final name = genericFoodName(food.food);
  return switch (labelServingGrams(food)) {
    final grams? => '${formatGrams(grams)} g $name',
    null => name,
  };
}

/// How many grams one label serving of [food] weighs, or null when the
/// label gives no serving in grams.
///
/// Online foods carry at most one portion, the label serving.
double? labelServingGrams(OnlineFood food) => switch (food.portions) {
  [final serving, ...] when serving.gramWeight > 0 => serving.gramWeight,
  _ => null,
};

/// [grams] with one decimal at most, and none for whole grams: "32",
/// "12.5".
String formatGrams(double grams) =>
    grams.toStringAsFixed(1).replaceFirst(RegExp(r'\.0$'), '');

/// A scanned product with what its whole package weighs.
extension ScannedPackage on ScannedProduct {
  /// This product, weighing [packageGrams] as a whole package when given,
  /// as when the user typed the weight from the label.
  ScannedProduct withPackageGrams(double? packageGrams) => (
    food: food,
    imageUrl: imageUrl,
    packageGrams: packageGrams ?? this.packageGrams,
  );
}
