// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_source.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The recipe's source, or null when it names none. The name is the one
/// the import read from the page, else the link's site ("seriouseats.com").

@ProviderFor(recipeSource)
final recipeSourceProvider = RecipeSourceFamily._();

/// The recipe's source, or null when it names none. The name is the one
/// the import read from the page, else the link's site ("seriouseats.com").

final class RecipeSourceProvider
    extends $FunctionalProvider<RecipeSource?, RecipeSource?, RecipeSource?>
    with $Provider<RecipeSource?> {
  /// The recipe's source, or null when it names none. The name is the one
  /// the import read from the page, else the link's site ("seriouseats.com").
  RecipeSourceProvider._({
    required RecipeSourceFamily super.from,
    required RecipeId super.argument,
  }) : super(
         retry: null,
         name: r'recipeSourceProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recipeSourceHash();

  @override
  String toString() {
    return r'recipeSourceProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<RecipeSource?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RecipeSource? create(Ref ref) {
    final argument = this.argument as RecipeId;
    return recipeSource(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecipeSource? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecipeSource?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeSourceProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recipeSourceHash() => r'33093c8f773455777fe832e64ef66bd6bb7e15c7';

/// The recipe's source, or null when it names none. The name is the one
/// the import read from the page, else the link's site ("seriouseats.com").

final class RecipeSourceFamily extends $Family
    with $FunctionalFamilyOverride<RecipeSource?, RecipeId> {
  RecipeSourceFamily._()
    : super(
        retry: null,
        name: r'recipeSourceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The recipe's source, or null when it names none. The name is the one
  /// the import read from the page, else the link's site ("seriouseats.com").

  RecipeSourceProvider call(RecipeId recipeId) =>
      RecipeSourceProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'recipeSourceProvider';
}
