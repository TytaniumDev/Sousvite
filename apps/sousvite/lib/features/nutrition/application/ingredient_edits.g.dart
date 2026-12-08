// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ingredient_edits.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ingredientEdits)
final ingredientEditsProvider = IngredientEditsProvider._();

final class IngredientEditsProvider
    extends
        $FunctionalProvider<IngredientEdits, IngredientEdits, IngredientEdits>
    with $Provider<IngredientEdits> {
  IngredientEditsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ingredientEditsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ingredientEditsHash();

  @$internal
  @override
  $ProviderElement<IngredientEdits> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  IngredientEdits create(Ref ref) {
    return ingredientEdits(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IngredientEdits value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IngredientEdits>(value),
    );
  }
}

String _$ingredientEditsHash() => r'a143791e632741faaea3e5a6df60a38045fde0e5';
