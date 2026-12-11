// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_arranging.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the library's main page is being arranged, like a phone's home
/// screen after a press and hold: the tiles wiggle, and a recipe in no
/// folder can be dragged onto a folder to file it.
///
/// Belongs to the page: it resets once nothing watches it.

@ProviderFor(LibraryArranging)
final libraryArrangingProvider = LibraryArrangingProvider._();

/// Whether the library's main page is being arranged, like a phone's home
/// screen after a press and hold: the tiles wiggle, and a recipe in no
/// folder can be dragged onto a folder to file it.
///
/// Belongs to the page: it resets once nothing watches it.
final class LibraryArrangingProvider
    extends $NotifierProvider<LibraryArranging, bool> {
  /// Whether the library's main page is being arranged, like a phone's home
  /// screen after a press and hold: the tiles wiggle, and a recipe in no
  /// folder can be dragged onto a folder to file it.
  ///
  /// Belongs to the page: it resets once nothing watches it.
  LibraryArrangingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryArrangingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryArrangingHash();

  @$internal
  @override
  LibraryArranging create() => LibraryArranging();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$libraryArrangingHash() => r'b9e0b1dbb5144c1601da2f5ac53140b406f5eff4';

/// Whether the library's main page is being arranged, like a phone's home
/// screen after a press and hold: the tiles wiggle, and a recipe in no
/// folder can be dragged onto a folder to file it.
///
/// Belongs to the page: it resets once nothing watches it.

abstract class _$LibraryArranging extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
