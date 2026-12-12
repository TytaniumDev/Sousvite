// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(linkService)
final linkServiceProvider = LinkServiceProvider._();

final class LinkServiceProvider
    extends $FunctionalProvider<LinkService, LinkService, LinkService>
    with $Provider<LinkService> {
  LinkServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'linkServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$linkServiceHash();

  @$internal
  @override
  $ProviderElement<LinkService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LinkService create(Ref ref) {
    return linkService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LinkService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LinkService>(value),
    );
  }
}

String _$linkServiceHash() => r'd0534fa0a465698c25912f1af0e5ea727baa3773';
