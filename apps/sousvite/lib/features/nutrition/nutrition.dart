/// The nutrition feature's public surface. Other features import only this
/// file; everything else in this folder is private to the feature.
library;

export 'application/auto_match.dart' show autoMatchProvider;
export 'application/nutrition_actions.dart'
    show NutritionActions, nutritionActionsProvider;
export 'application/nutrition_math.dart' show amountChanged;
export 'application/nutrition_providers.dart'
    show isLineUnmatchedProvider, nutritionMatchesProvider;
export 'application/scanned_food.dart' show ScannedPackage, scannedLineText;
export 'nutrition_routes.dart';
export 'presentation/ingredient_sheet.dart' show showIngredientSheet;
export 'presentation/match_library_tile.dart' show MatchLibraryTile;
export 'presentation/missing_nutrition_mark.dart' show MissingNutritionMark;
export 'presentation/nutrition_summary.dart' show NutritionSummary;
export 'presentation/scan_amount_dialog.dart'
    show ScanAmount, showScanAmountDialog;
export 'presentation/scan_food_dialog.dart' show showScanFoodDialog;
export 'presentation/scanned_food_details.dart' show ScannedFoodDetails;
