// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_read_state_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(localReadStateStore)
final localReadStateStoreProvider = LocalReadStateStoreProvider._();

final class LocalReadStateStoreProvider
    extends
        $FunctionalProvider<
          LocalReadStateStore,
          LocalReadStateStore,
          LocalReadStateStore
        >
    with $Provider<LocalReadStateStore> {
  LocalReadStateStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localReadStateStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localReadStateStoreHash();

  @$internal
  @override
  $ProviderElement<LocalReadStateStore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LocalReadStateStore create(Ref ref) {
    return localReadStateStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalReadStateStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalReadStateStore>(value),
    );
  }
}

String _$localReadStateStoreHash() =>
    r'064f88147253c1346478c773ca028e4b75cb76af';
