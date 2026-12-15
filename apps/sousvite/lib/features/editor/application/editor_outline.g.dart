// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'editor_outline.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The draft's ingredient sections, in order.

@ProviderFor(EditorIngredientSectionIds)
final editorIngredientSectionIdsProvider = EditorIngredientSectionIdsFamily._();

/// The draft's ingredient sections, in order.
final class EditorIngredientSectionIdsProvider
    extends
        $NotifierProvider<
          EditorIngredientSectionIds,
          List<IngredientSectionId>
        > {
  /// The draft's ingredient sections, in order.
  EditorIngredientSectionIdsProvider._({
    required EditorIngredientSectionIdsFamily super.from,
    required RecipeId super.argument,
  }) : super(
         retry: null,
         name: r'editorIngredientSectionIdsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorIngredientSectionIdsHash();

  @override
  String toString() {
    return r'editorIngredientSectionIdsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  EditorIngredientSectionIds create() => EditorIngredientSectionIds();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<IngredientSectionId> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<IngredientSectionId>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorIngredientSectionIdsProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorIngredientSectionIdsHash() =>
    r'3d2f33791e48f02658638721e1d42f558392a664';

/// The draft's ingredient sections, in order.

final class EditorIngredientSectionIdsFamily extends $Family
    with
        $ClassFamilyOverride<
          EditorIngredientSectionIds,
          List<IngredientSectionId>,
          List<IngredientSectionId>,
          List<IngredientSectionId>,
          RecipeId
        > {
  EditorIngredientSectionIdsFamily._()
    : super(
        retry: null,
        name: r'editorIngredientSectionIdsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The draft's ingredient sections, in order.

  EditorIngredientSectionIdsProvider call(RecipeId recipeId) =>
      EditorIngredientSectionIdsProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'editorIngredientSectionIdsProvider';
}

/// The draft's ingredient sections, in order.

abstract class _$EditorIngredientSectionIds
    extends $Notifier<List<IngredientSectionId>> {
  late final _$args = ref.$arg as RecipeId;
  RecipeId get recipeId => _$args;

  List<IngredientSectionId> build(RecipeId recipeId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<List<IngredientSectionId>, List<IngredientSectionId>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<IngredientSectionId>, List<IngredientSectionId>>,
              List<IngredientSectionId>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// The draft's ingredient lines in [sectionId], or the loose lines when
/// it is null.

@ProviderFor(EditorLineIds)
final editorLineIdsProvider = EditorLineIdsFamily._();

/// The draft's ingredient lines in [sectionId], or the loose lines when
/// it is null.
final class EditorLineIdsProvider
    extends $NotifierProvider<EditorLineIds, List<IngredientLineId>> {
  /// The draft's ingredient lines in [sectionId], or the loose lines when
  /// it is null.
  EditorLineIdsProvider._({
    required EditorLineIdsFamily super.from,
    required (RecipeId, IngredientSectionId?) super.argument,
  }) : super(
         retry: null,
         name: r'editorLineIdsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorLineIdsHash();

  @override
  String toString() {
    return r'editorLineIdsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  EditorLineIds create() => EditorLineIds();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<IngredientLineId> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<IngredientLineId>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorLineIdsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorLineIdsHash() => r'0bb1de87c1ea1cdb1abff6e600b78c75bb365f47';

/// The draft's ingredient lines in [sectionId], or the loose lines when
/// it is null.

final class EditorLineIdsFamily extends $Family
    with
        $ClassFamilyOverride<
          EditorLineIds,
          List<IngredientLineId>,
          List<IngredientLineId>,
          List<IngredientLineId>,
          (RecipeId, IngredientSectionId?)
        > {
  EditorLineIdsFamily._()
    : super(
        retry: null,
        name: r'editorLineIdsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The draft's ingredient lines in [sectionId], or the loose lines when
  /// it is null.

  EditorLineIdsProvider call(
    RecipeId recipeId,
    IngredientSectionId? sectionId,
  ) => EditorLineIdsProvider._(argument: (recipeId, sectionId), from: this);

  @override
  String toString() => r'editorLineIdsProvider';
}

/// The draft's ingredient lines in [sectionId], or the loose lines when
/// it is null.

abstract class _$EditorLineIds extends $Notifier<List<IngredientLineId>> {
  late final _$args = ref.$arg as (RecipeId, IngredientSectionId?);
  RecipeId get recipeId => _$args.$1;
  IngredientSectionId? get sectionId => _$args.$2;

  List<IngredientLineId> build(
    RecipeId recipeId,
    IngredientSectionId? sectionId,
  );
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<List<IngredientLineId>, List<IngredientLineId>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<IngredientLineId>, List<IngredientLineId>>,
              List<IngredientLineId>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}

/// The draft's step sections, in order.

@ProviderFor(EditorStepSectionIds)
final editorStepSectionIdsProvider = EditorStepSectionIdsFamily._();

/// The draft's step sections, in order.
final class EditorStepSectionIdsProvider
    extends $NotifierProvider<EditorStepSectionIds, List<StepSectionId>> {
  /// The draft's step sections, in order.
  EditorStepSectionIdsProvider._({
    required EditorStepSectionIdsFamily super.from,
    required RecipeId super.argument,
  }) : super(
         retry: null,
         name: r'editorStepSectionIdsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorStepSectionIdsHash();

  @override
  String toString() {
    return r'editorStepSectionIdsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  EditorStepSectionIds create() => EditorStepSectionIds();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<StepSectionId> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<StepSectionId>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorStepSectionIdsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorStepSectionIdsHash() =>
    r'8c4d13d49a00e9790c2fa8a3317bc1cb8d73e6cd';

/// The draft's step sections, in order.

final class EditorStepSectionIdsFamily extends $Family
    with
        $ClassFamilyOverride<
          EditorStepSectionIds,
          List<StepSectionId>,
          List<StepSectionId>,
          List<StepSectionId>,
          RecipeId
        > {
  EditorStepSectionIdsFamily._()
    : super(
        retry: null,
        name: r'editorStepSectionIdsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The draft's step sections, in order.

  EditorStepSectionIdsProvider call(RecipeId recipeId) =>
      EditorStepSectionIdsProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'editorStepSectionIdsProvider';
}

/// The draft's step sections, in order.

abstract class _$EditorStepSectionIds extends $Notifier<List<StepSectionId>> {
  late final _$args = ref.$arg as RecipeId;
  RecipeId get recipeId => _$args;

  List<StepSectionId> build(RecipeId recipeId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<StepSectionId>, List<StepSectionId>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<StepSectionId>, List<StepSectionId>>,
              List<StepSectionId>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// The draft's steps in [sectionId], or the loose steps when it is null.

@ProviderFor(EditorStepIds)
final editorStepIdsProvider = EditorStepIdsFamily._();

/// The draft's steps in [sectionId], or the loose steps when it is null.
final class EditorStepIdsProvider
    extends $NotifierProvider<EditorStepIds, List<RecipeStepId>> {
  /// The draft's steps in [sectionId], or the loose steps when it is null.
  EditorStepIdsProvider._({
    required EditorStepIdsFamily super.from,
    required (RecipeId, StepSectionId?) super.argument,
  }) : super(
         retry: null,
         name: r'editorStepIdsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorStepIdsHash();

  @override
  String toString() {
    return r'editorStepIdsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  EditorStepIds create() => EditorStepIds();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<RecipeStepId> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<RecipeStepId>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorStepIdsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorStepIdsHash() => r'd54acbbbf9146741b8fb1fc2a64b54d696b6e048';

/// The draft's steps in [sectionId], or the loose steps when it is null.

final class EditorStepIdsFamily extends $Family
    with
        $ClassFamilyOverride<
          EditorStepIds,
          List<RecipeStepId>,
          List<RecipeStepId>,
          List<RecipeStepId>,
          (RecipeId, StepSectionId?)
        > {
  EditorStepIdsFamily._()
    : super(
        retry: null,
        name: r'editorStepIdsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The draft's steps in [sectionId], or the loose steps when it is null.

  EditorStepIdsProvider call(RecipeId recipeId, StepSectionId? sectionId) =>
      EditorStepIdsProvider._(argument: (recipeId, sectionId), from: this);

  @override
  String toString() => r'editorStepIdsProvider';
}

/// The draft's steps in [sectionId], or the loose steps when it is null.

abstract class _$EditorStepIds extends $Notifier<List<RecipeStepId>> {
  late final _$args = ref.$arg as (RecipeId, StepSectionId?);
  RecipeId get recipeId => _$args.$1;
  StepSectionId? get sectionId => _$args.$2;

  List<RecipeStepId> build(RecipeId recipeId, StepSectionId? sectionId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<RecipeStepId>, List<RecipeStepId>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<RecipeStepId>, List<RecipeStepId>>,
              List<RecipeStepId>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}

/// The product a draft line was scanned from in this edit, or null.

@ProviderFor(editorScannedProduct)
final editorScannedProductProvider = EditorScannedProductFamily._();

/// The product a draft line was scanned from in this edit, or null.

final class EditorScannedProductProvider
    extends
        $FunctionalProvider<ScannedProduct?, ScannedProduct?, ScannedProduct?>
    with $Provider<ScannedProduct?> {
  /// The product a draft line was scanned from in this edit, or null.
  EditorScannedProductProvider._({
    required EditorScannedProductFamily super.from,
    required (RecipeId, IngredientLineId) super.argument,
  }) : super(
         retry: null,
         name: r'editorScannedProductProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorScannedProductHash();

  @override
  String toString() {
    return r'editorScannedProductProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<ScannedProduct?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ScannedProduct? create(Ref ref) {
    final argument = this.argument as (RecipeId, IngredientLineId);
    return editorScannedProduct(ref, argument.$1, argument.$2);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScannedProduct? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScannedProduct?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorScannedProductProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorScannedProductHash() =>
    r'a7646f52ddf9476373fc0bfd76df899cf5b572df';

/// The product a draft line was scanned from in this edit, or null.

final class EditorScannedProductFamily extends $Family
    with
        $FunctionalFamilyOverride<
          ScannedProduct?,
          (RecipeId, IngredientLineId)
        > {
  EditorScannedProductFamily._()
    : super(
        retry: null,
        name: r'editorScannedProductProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The product a draft line was scanned from in this edit, or null.

  EditorScannedProductProvider call(
    RecipeId recipeId,
    IngredientLineId lineId,
  ) => EditorScannedProductProvider._(argument: (recipeId, lineId), from: this);

  @override
  String toString() => r'editorScannedProductProvider';
}

/// What the user said a scanned line uses, in grams, or null to weigh the
/// line's own amount.

@ProviderFor(editorScannedGrams)
final editorScannedGramsProvider = EditorScannedGramsFamily._();

/// What the user said a scanned line uses, in grams, or null to weigh the
/// line's own amount.

final class EditorScannedGramsProvider
    extends $FunctionalProvider<double?, double?, double?>
    with $Provider<double?> {
  /// What the user said a scanned line uses, in grams, or null to weigh the
  /// line's own amount.
  EditorScannedGramsProvider._({
    required EditorScannedGramsFamily super.from,
    required (RecipeId, IngredientLineId) super.argument,
  }) : super(
         retry: null,
         name: r'editorScannedGramsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorScannedGramsHash();

  @override
  String toString() {
    return r'editorScannedGramsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<double?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  double? create(Ref ref) {
    final argument = this.argument as (RecipeId, IngredientLineId);
    return editorScannedGrams(ref, argument.$1, argument.$2);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorScannedGramsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorScannedGramsHash() =>
    r'f62175aa8a314260953a77116e332a0a3a20e777';

/// What the user said a scanned line uses, in grams, or null to weigh the
/// line's own amount.

final class EditorScannedGramsFamily extends $Family
    with $FunctionalFamilyOverride<double?, (RecipeId, IngredientLineId)> {
  EditorScannedGramsFamily._()
    : super(
        retry: null,
        name: r'editorScannedGramsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// What the user said a scanned line uses, in grams, or null to weigh the
  /// line's own amount.

  EditorScannedGramsProvider call(RecipeId recipeId, IngredientLineId lineId) =>
      EditorScannedGramsProvider._(argument: (recipeId, lineId), from: this);

  @override
  String toString() => r'editorScannedGramsProvider';
}

/// One draft line, or null once it is removed.

@ProviderFor(editorLine)
final editorLineProvider = EditorLineFamily._();

/// One draft line, or null once it is removed.

final class EditorLineProvider
    extends
        $FunctionalProvider<IngredientLine?, IngredientLine?, IngredientLine?>
    with $Provider<IngredientLine?> {
  /// One draft line, or null once it is removed.
  EditorLineProvider._({
    required EditorLineFamily super.from,
    required (RecipeId, IngredientLineId) super.argument,
  }) : super(
         retry: null,
         name: r'editorLineProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorLineHash();

  @override
  String toString() {
    return r'editorLineProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<IngredientLine?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  IngredientLine? create(Ref ref) {
    final argument = this.argument as (RecipeId, IngredientLineId);
    return editorLine(ref, argument.$1, argument.$2);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IngredientLine? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IngredientLine?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorLineProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorLineHash() => r'774db5911caa08e54352980c5762600f46cdd9a6';

/// One draft line, or null once it is removed.

final class EditorLineFamily extends $Family
    with
        $FunctionalFamilyOverride<
          IngredientLine?,
          (RecipeId, IngredientLineId)
        > {
  EditorLineFamily._()
    : super(
        retry: null,
        name: r'editorLineProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One draft line, or null once it is removed.

  EditorLineProvider call(RecipeId recipeId, IngredientLineId lineId) =>
      EditorLineProvider._(argument: (recipeId, lineId), from: this);

  @override
  String toString() => r'editorLineProvider';
}

/// Whether [lineId] can have its package's barcode scanned for its
/// nutrition: it names an ingredient, and no product was scanned for it in
/// this edit. A matched line can be scanned too, to replace its food with
/// the product used.

@ProviderFor(editorLineCanScan)
final editorLineCanScanProvider = EditorLineCanScanFamily._();

/// Whether [lineId] can have its package's barcode scanned for its
/// nutrition: it names an ingredient, and no product was scanned for it in
/// this edit. A matched line can be scanned too, to replace its food with
/// the product used.

final class EditorLineCanScanProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether [lineId] can have its package's barcode scanned for its
  /// nutrition: it names an ingredient, and no product was scanned for it in
  /// this edit. A matched line can be scanned too, to replace its food with
  /// the product used.
  EditorLineCanScanProvider._({
    required EditorLineCanScanFamily super.from,
    required (RecipeId, IngredientLineId) super.argument,
  }) : super(
         retry: null,
         name: r'editorLineCanScanProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorLineCanScanHash();

  @override
  String toString() {
    return r'editorLineCanScanProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as (RecipeId, IngredientLineId);
    return editorLineCanScan(ref, argument.$1, argument.$2);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorLineCanScanProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorLineCanScanHash() => r'a42c5b3cf8449289b364f0c36ee4e3100df1cd61';

/// Whether [lineId] can have its package's barcode scanned for its
/// nutrition: it names an ingredient, and no product was scanned for it in
/// this edit. A matched line can be scanned too, to replace its food with
/// the product used.

final class EditorLineCanScanFamily extends $Family
    with $FunctionalFamilyOverride<bool, (RecipeId, IngredientLineId)> {
  EditorLineCanScanFamily._()
    : super(
        retry: null,
        name: r'editorLineCanScanProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Whether [lineId] can have its package's barcode scanned for its
  /// nutrition: it names an ingredient, and no product was scanned for it in
  /// this edit. A matched line can be scanned too, to replace its food with
  /// the product used.

  EditorLineCanScanProvider call(RecipeId recipeId, IngredientLineId lineId) =>
      EditorLineCanScanProvider._(argument: (recipeId, lineId), from: this);

  @override
  String toString() => r'editorLineCanScanProvider';
}

/// The [PerServingTotal] of [lineId], or null when it isn't written per
/// serving or has no amount.

@ProviderFor(editorPerServingTotal)
final editorPerServingTotalProvider = EditorPerServingTotalFamily._();

/// The [PerServingTotal] of [lineId], or null when it isn't written per
/// serving or has no amount.

final class EditorPerServingTotalProvider
    extends
        $FunctionalProvider<
          PerServingTotal?,
          PerServingTotal?,
          PerServingTotal?
        >
    with $Provider<PerServingTotal?> {
  /// The [PerServingTotal] of [lineId], or null when it isn't written per
  /// serving or has no amount.
  EditorPerServingTotalProvider._({
    required EditorPerServingTotalFamily super.from,
    required (RecipeId, IngredientLineId) super.argument,
  }) : super(
         retry: null,
         name: r'editorPerServingTotalProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorPerServingTotalHash();

  @override
  String toString() {
    return r'editorPerServingTotalProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<PerServingTotal?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PerServingTotal? create(Ref ref) {
    final argument = this.argument as (RecipeId, IngredientLineId);
    return editorPerServingTotal(ref, argument.$1, argument.$2);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PerServingTotal? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PerServingTotal?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorPerServingTotalProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorPerServingTotalHash() =>
    r'c93a0abb513ffd5deb07ac9a2a685a17a2afd2cc';

/// The [PerServingTotal] of [lineId], or null when it isn't written per
/// serving or has no amount.

final class EditorPerServingTotalFamily extends $Family
    with
        $FunctionalFamilyOverride<
          PerServingTotal?,
          (RecipeId, IngredientLineId)
        > {
  EditorPerServingTotalFamily._()
    : super(
        retry: null,
        name: r'editorPerServingTotalProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The [PerServingTotal] of [lineId], or null when it isn't written per
  /// serving or has no amount.

  EditorPerServingTotalProvider call(
    RecipeId recipeId,
    IngredientLineId lineId,
  ) =>
      EditorPerServingTotalProvider._(argument: (recipeId, lineId), from: this);

  @override
  String toString() => r'editorPerServingTotalProvider';
}

/// Whether a draft line can be switched to per serving, which needs a
/// name, and whether it is.

@ProviderFor(editorLinePerServing)
final editorLinePerServingProvider = EditorLinePerServingFamily._();

/// Whether a draft line can be switched to per serving, which needs a
/// name, and whether it is.

final class EditorLinePerServingProvider
    extends
        $FunctionalProvider<
          ({bool canToggle, bool perServing}),
          ({bool canToggle, bool perServing}),
          ({bool canToggle, bool perServing})
        >
    with $Provider<({bool canToggle, bool perServing})> {
  /// Whether a draft line can be switched to per serving, which needs a
  /// name, and whether it is.
  EditorLinePerServingProvider._({
    required EditorLinePerServingFamily super.from,
    required (RecipeId, IngredientLineId) super.argument,
  }) : super(
         retry: null,
         name: r'editorLinePerServingProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorLinePerServingHash();

  @override
  String toString() {
    return r'editorLinePerServingProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<({bool canToggle, bool perServing})> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ({bool canToggle, bool perServing}) create(Ref ref) {
    final argument = this.argument as (RecipeId, IngredientLineId);
    return editorLinePerServing(ref, argument.$1, argument.$2);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(({bool canToggle, bool perServing}) value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<({bool canToggle, bool perServing})>(
        value,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorLinePerServingProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorLinePerServingHash() =>
    r'7f838e121ef7176a6318860a1be1f4b53892ab8a';

/// Whether a draft line can be switched to per serving, which needs a
/// name, and whether it is.

final class EditorLinePerServingFamily extends $Family
    with
        $FunctionalFamilyOverride<
          ({bool canToggle, bool perServing}),
          (RecipeId, IngredientLineId)
        > {
  EditorLinePerServingFamily._()
    : super(
        retry: null,
        name: r'editorLinePerServingProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Whether a draft line can be switched to per serving, which needs a
  /// name, and whether it is.

  EditorLinePerServingProvider call(
    RecipeId recipeId,
    IngredientLineId lineId,
  ) => EditorLinePerServingProvider._(argument: (recipeId, lineId), from: this);

  @override
  String toString() => r'editorLinePerServingProvider';
}

/// Whether a saved line has no nutrition and nothing scanned for it in
/// this edit, so the editor offers to scan its package.

@ProviderFor(editorLineMissingNutrition)
final editorLineMissingNutritionProvider = EditorLineMissingNutritionFamily._();

/// Whether a saved line has no nutrition and nothing scanned for it in
/// this edit, so the editor offers to scan its package.

final class EditorLineMissingNutritionProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether a saved line has no nutrition and nothing scanned for it in
  /// this edit, so the editor offers to scan its package.
  EditorLineMissingNutritionProvider._({
    required EditorLineMissingNutritionFamily super.from,
    required (RecipeId, IngredientLineId) super.argument,
  }) : super(
         retry: null,
         name: r'editorLineMissingNutritionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editorLineMissingNutritionHash();

  @override
  String toString() {
    return r'editorLineMissingNutritionProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as (RecipeId, IngredientLineId);
    return editorLineMissingNutrition(ref, argument.$1, argument.$2);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EditorLineMissingNutritionProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editorLineMissingNutritionHash() =>
    r'f61eff82687abde027344ef06ae489faa9c70afb';

/// Whether a saved line has no nutrition and nothing scanned for it in
/// this edit, so the editor offers to scan its package.

final class EditorLineMissingNutritionFamily extends $Family
    with $FunctionalFamilyOverride<bool, (RecipeId, IngredientLineId)> {
  EditorLineMissingNutritionFamily._()
    : super(
        retry: null,
        name: r'editorLineMissingNutritionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Whether a saved line has no nutrition and nothing scanned for it in
  /// this edit, so the editor offers to scan its package.

  EditorLineMissingNutritionProvider call(
    RecipeId recipeId,
    IngredientLineId lineId,
  ) => EditorLineMissingNutritionProvider._(
    argument: (recipeId, lineId),
    from: this,
  );

  @override
  String toString() => r'editorLineMissingNutritionProvider';
}
