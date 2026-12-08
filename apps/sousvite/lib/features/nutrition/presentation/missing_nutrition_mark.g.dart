// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'missing_nutrition_mark.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One line's ingredient name, else its text.

@ProviderFor(_lineName)
final _lineNameProvider = _LineNameFamily._();

/// One line's ingredient name, else its text.

final class _LineNameProvider
    extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  /// One line's ingredient name, else its text.
  _LineNameProvider._({
    required _LineNameFamily super.from,
    required (RecipeId, IngredientLineId) super.argument,
  }) : super(
         retry: null,
         name: r'_lineNameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$_lineNameHash();

  @override
  String toString() {
    return r'_lineNameProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    final argument = this.argument as (RecipeId, IngredientLineId);
    return _lineName(ref, argument.$1, argument.$2);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is _LineNameProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$_lineNameHash() => r'1156d31904b6a156984efc0fc4d1d2a8ee743176';

/// One line's ingredient name, else its text.

final class _LineNameFamily extends $Family
    with $FunctionalFamilyOverride<String?, (RecipeId, IngredientLineId)> {
  _LineNameFamily._()
    : super(
        retry: null,
        name: r'_lineNameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One line's ingredient name, else its text.

  _LineNameProvider call(RecipeId recipeId, IngredientLineId lineId) =>
      _LineNameProvider._(argument: (recipeId, lineId), from: this);

  @override
  String toString() => r'_lineNameProvider';
}
