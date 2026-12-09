// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ingredient_plan.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The recipe's ingredients grouped by the step that uses them, with the
/// prep they need first (PRD 7.2).
///
/// A line belongs to the step where smart step text places its amount,
/// as in cooking mode, so a line used in two steps is listed under the
/// first. Null when no step mentions any line, as in a recipe without
/// steps; the page then lists the ingredients by section.
///
/// A step that adds two or more spices gets a spice bowl, so they can be
/// measured into one bowl ahead and added at once. Measured salt and
/// black pepper join a step's bowl when it has a spice.

@ProviderFor(ingredientPlan)
final ingredientPlanProvider = IngredientPlanFamily._();

/// The recipe's ingredients grouped by the step that uses them, with the
/// prep they need first (PRD 7.2).
///
/// A line belongs to the step where smart step text places its amount,
/// as in cooking mode, so a line used in two steps is listed under the
/// first. Null when no step mentions any line, as in a recipe without
/// steps; the page then lists the ingredients by section.
///
/// A step that adds two or more spices gets a spice bowl, so they can be
/// measured into one bowl ahead and added at once. Measured salt and
/// black pepper join a step's bowl when it has a spice.

final class IngredientPlanProvider
    extends
        $FunctionalProvider<
          AsyncValue<IngredientPlan?>,
          AsyncValue<IngredientPlan?>,
          AsyncValue<IngredientPlan?>
        >
    with $Provider<AsyncValue<IngredientPlan?>> {
  /// The recipe's ingredients grouped by the step that uses them, with the
  /// prep they need first (PRD 7.2).
  ///
  /// A line belongs to the step where smart step text places its amount,
  /// as in cooking mode, so a line used in two steps is listed under the
  /// first. Null when no step mentions any line, as in a recipe without
  /// steps; the page then lists the ingredients by section.
  ///
  /// A step that adds two or more spices gets a spice bowl, so they can be
  /// measured into one bowl ahead and added at once. Measured salt and
  /// black pepper join a step's bowl when it has a spice.
  IngredientPlanProvider._({
    required IngredientPlanFamily super.from,
    required RecipeId super.argument,
  }) : super(
         retry: null,
         name: r'ingredientPlanProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ingredientPlanHash();

  @override
  String toString() {
    return r'ingredientPlanProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<AsyncValue<IngredientPlan?>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<IngredientPlan?> create(Ref ref) {
    final argument = this.argument as RecipeId;
    return ingredientPlan(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<IngredientPlan?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<IngredientPlan?>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is IngredientPlanProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ingredientPlanHash() => r'806979d7a670282625f4e0e3497d3015624e0c43';

/// The recipe's ingredients grouped by the step that uses them, with the
/// prep they need first (PRD 7.2).
///
/// A line belongs to the step where smart step text places its amount,
/// as in cooking mode, so a line used in two steps is listed under the
/// first. Null when no step mentions any line, as in a recipe without
/// steps; the page then lists the ingredients by section.
///
/// A step that adds two or more spices gets a spice bowl, so they can be
/// measured into one bowl ahead and added at once. Measured salt and
/// black pepper join a step's bowl when it has a spice.

final class IngredientPlanFamily extends $Family
    with $FunctionalFamilyOverride<AsyncValue<IngredientPlan?>, RecipeId> {
  IngredientPlanFamily._()
    : super(
        retry: null,
        name: r'ingredientPlanProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The recipe's ingredients grouped by the step that uses them, with the
  /// prep they need first (PRD 7.2).
  ///
  /// A line belongs to the step where smart step text places its amount,
  /// as in cooking mode, so a line used in two steps is listed under the
  /// first. Null when no step mentions any line, as in a recipe without
  /// steps; the page then lists the ingredients by section.
  ///
  /// A step that adds two or more spices gets a spice bowl, so they can be
  /// measured into one bowl ahead and added at once. Measured salt and
  /// black pepper join a step's bowl when it has a spice.

  IngredientPlanProvider call(RecipeId recipeId) =>
      IngredientPlanProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'ingredientPlanProvider';
}
