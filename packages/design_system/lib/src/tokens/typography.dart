import 'package:material_ui/material_ui.dart';

/// Font families bundled with this package (DESIGN_SYSTEM.md §5.1).
abstract final class AppFonts() {
  /// The package that bundles the fonts, for `TextStyle.package`.
  static const package = 'design_system';

  /// Serif for recipe names, headings, and section titles.
  static const serif = 'Newsreader';

  /// Sans for everything else, including every number.
  static const sans = 'Plus Jakarta Sans';
}

/// Builds a style in one of our variable fonts.
///
/// Both fonts are variable. Since Flutter 3.41 a [FontWeight] drives the
/// `wght` axis directly, so the weight needs no font variation. Newsreader
/// also gets its optical size axis set to the text size, which keeps it crisp
/// from 22 to 57 px.
TextStyle appTextStyle({
  required String family,
  required int weight,
  double? size,
  double? height,
  bool tabular = false,
}) {
  final opticalSize = family == AppFonts.serif && size != null
      ? FontVariation.opticalSize(size.clamp(6, 72))
      : null;
  return TextStyle(
    package: AppFonts.package,
    fontFamily: family,
    fontSize: size,
    height: height,
    fontWeight: FontWeight(weight),
    fontVariations: opticalSize == null ? null : [opticalSize],
    fontFeatures: tabular ? const [FontFeature.tabularFigures()] : null,
  );
}

/// Material 3's type roles with our families and weights (§5.2).
///
/// Sizes and line heights are Material's, repeated here so the theme is
/// complete on its own and the serif's optical size can follow the size.
/// Letter spacing and colors come from Material's defaults.
abstract final class AppTextTheme() {
  /// The text theme for every scheme.
  static final textTheme = TextTheme(
    displayLarge: _serif(500, 57, 64),
    displayMedium: _serif(500, 45, 52),
    displaySmall: _serif(500, 36, 44),
    headlineLarge: _serif(600, 32, 40),
    headlineMedium: _serif(600, 28, 36),
    headlineSmall: _serif(600, 24, 32),
    titleLarge: _serif(600, 22, 28),
    titleMedium: _sans(600, 16, 24),
    titleSmall: _sans(600, 14, 20),
    bodyLarge: _sans(400, 16, 24),
    bodyMedium: _sans(400, 14, 20),
    bodySmall: _sans(400, 12, 16),
    labelLarge: _sans(600, 14, 20),
    labelMedium: _sans(600, 12, 16),
    labelSmall: _sans(600, 11, 16),
  );

  static TextStyle _serif(int weight, double size, double lineHeight) =>
      appTextStyle(
        family: AppFonts.serif,
        weight: weight,
        size: size,
        height: lineHeight / size,
      );

  static TextStyle _sans(int weight, double size, double lineHeight) =>
      appTextStyle(
        family: AppFonts.sans,
        weight: weight,
        size: size,
        height: lineHeight / size,
      );
}

/// App-specific text styles (DESIGN_SYSTEM.md §5.3), all in Plus Jakarta
/// Sans. Read them with `context.appText`.
///
/// Cooking styles come in a compact size and a `Large` size for medium and
/// expanded windows.
@immutable
class const AppTypography({
  /// Calories per serving at the top of the nutrition card.
  required final TextStyle numberHero,

  /// Macro grams in the macro summary.
  required final TextStyle numberLarge,

  /// Values in nutrition tables, grocery quantities.
  required final TextStyle number,

  /// An amount inside running text. Inherits the surrounding size.
  required final TextStyle amount,

  /// The amount column of an ingredient row, a step larger than the name
  /// so amounts stand out when scanning the list.
  required final TextStyle ingredientAmount,

  /// Step text in cooking mode on compact windows.
  required final TextStyle cookingStep,

  /// Step text in cooking mode on medium and expanded windows.
  required final TextStyle cookingStepLarge,

  /// Amounts inside cooking steps on compact windows.
  required final TextStyle cookingAmount,

  /// Amounts inside cooking steps on medium and expanded windows.
  required final TextStyle cookingAmountLarge,

  /// Names in the ingredients-for-this-step checklist, smaller than body
  /// text so the list leaves room for the step.
  required final TextStyle cookingIngredient,

  /// Amounts in the ingredients-for-this-step checklist.
  required final TextStyle cookingIngredientAmount,

  /// Cooking mode headings, such as "Ingredients for this step".
  required final TextStyle cookingSection,

  /// Timer countdowns.
  required final TextStyle cookingTimer,

  /// The words on a timer button: "Start a timer for 8 minutes".
  required final TextStyle cookingTimerLabel,
}) extends ThemeExtension<AppTypography> {
  /// The same styles for every scheme. Colors come from the widget.
  static final standard = AppTypography(
    numberHero: _sans(600, 32, 40, tabular: true),
    numberLarge: _sans(600, 20, 28, tabular: true),
    number: _sans(500, 14, 20, tabular: true),
    amount: appTextStyle(family: AppFonts.sans, weight: 600, tabular: true),
    ingredientAmount: _sans(600, 18, 24, tabular: true),
    cookingStep: _sans(400, 28, 40),
    cookingStepLarge: _sans(400, 34, 48),
    cookingAmount: _sans(700, 28, 40, tabular: true),
    cookingAmountLarge: _sans(700, 34, 48, tabular: true),
    cookingIngredient: _sans(400, 14, 20),
    cookingIngredientAmount: _sans(600, 15, 20, tabular: true),
    cookingSection: _sans(600, 18, 24),
    cookingTimer: _sans(600, 40, 48, tabular: true),
    cookingTimerLabel: _sans(600, 20, 28),
  );

  static TextStyle _sans(
    int weight,
    double size,
    double lineHeight, {
    bool tabular = false,
  }) => appTextStyle(
    family: AppFonts.sans,
    weight: weight,
    size: size,
    height: lineHeight / size,
    tabular: tabular,
  );

  @override
  AppTypography copyWith({
    TextStyle? numberHero,
    TextStyle? numberLarge,
    TextStyle? number,
    TextStyle? amount,
    TextStyle? ingredientAmount,
    TextStyle? cookingStep,
    TextStyle? cookingStepLarge,
    TextStyle? cookingAmount,
    TextStyle? cookingAmountLarge,
    TextStyle? cookingIngredient,
    TextStyle? cookingIngredientAmount,
    TextStyle? cookingSection,
    TextStyle? cookingTimer,
    TextStyle? cookingTimerLabel,
  }) => AppTypography(
    numberHero: numberHero ?? this.numberHero,
    numberLarge: numberLarge ?? this.numberLarge,
    number: number ?? this.number,
    amount: amount ?? this.amount,
    ingredientAmount: ingredientAmount ?? this.ingredientAmount,
    cookingStep: cookingStep ?? this.cookingStep,
    cookingStepLarge: cookingStepLarge ?? this.cookingStepLarge,
    cookingAmount: cookingAmount ?? this.cookingAmount,
    cookingAmountLarge: cookingAmountLarge ?? this.cookingAmountLarge,
    cookingIngredient: cookingIngredient ?? this.cookingIngredient,
    cookingIngredientAmount:
        cookingIngredientAmount ?? this.cookingIngredientAmount,
    cookingSection: cookingSection ?? this.cookingSection,
    cookingTimer: cookingTimer ?? this.cookingTimer,
    cookingTimerLabel: cookingTimerLabel ?? this.cookingTimerLabel,
  );

  @override
  AppTypography lerp(AppTypography? other, double t) {
    if (other == null) return this;
    TextStyle mix(TextStyle a, TextStyle b) => TextStyle.lerp(a, b, t)!;
    return AppTypography(
      numberHero: mix(numberHero, other.numberHero),
      numberLarge: mix(numberLarge, other.numberLarge),
      number: mix(number, other.number),
      amount: mix(amount, other.amount),
      ingredientAmount: mix(ingredientAmount, other.ingredientAmount),
      cookingStep: mix(cookingStep, other.cookingStep),
      cookingStepLarge: mix(cookingStepLarge, other.cookingStepLarge),
      cookingAmount: mix(cookingAmount, other.cookingAmount),
      cookingAmountLarge: mix(cookingAmountLarge, other.cookingAmountLarge),
      cookingIngredient: mix(cookingIngredient, other.cookingIngredient),
      cookingIngredientAmount: mix(
        cookingIngredientAmount,
        other.cookingIngredientAmount,
      ),
      cookingSection: mix(cookingSection, other.cookingSection),
      cookingTimer: mix(cookingTimer, other.cookingTimer),
      cookingTimerLabel: mix(cookingTimerLabel, other.cookingTimerLabel),
    );
  }
}
