// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mockConfig)
final mockConfigProvider = MockConfigProvider._();

final class MockConfigProvider
    extends $FunctionalProvider<MockConfig, MockConfig, MockConfig>
    with $Provider<MockConfig> {
  MockConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockConfigHash();

  @$internal
  @override
  $ProviderElement<MockConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MockConfig create(Ref ref) {
    return mockConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockConfig>(value),
    );
  }
}

String _$mockConfigHash() => r'3985ad3eb6aae3429f350e7b79a43b3bb0954ae7';

@ProviderFor(mockNoticesAdapter)
final mockNoticesAdapterProvider = MockNoticesAdapterProvider._();

final class MockNoticesAdapterProvider
    extends
        $FunctionalProvider<
          MockNoticesAdapter,
          MockNoticesAdapter,
          MockNoticesAdapter
        >
    with $Provider<MockNoticesAdapter> {
  MockNoticesAdapterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockNoticesAdapterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockNoticesAdapterHash();

  @$internal
  @override
  $ProviderElement<MockNoticesAdapter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MockNoticesAdapter create(Ref ref) {
    return mockNoticesAdapter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockNoticesAdapter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockNoticesAdapter>(value),
    );
  }
}

String _$mockNoticesAdapterHash() =>
    r'5d1f79d41506f5202251d3f4305174e99c3bd62c';

@ProviderFor(dio)
final dioProvider = DioProvider._();

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'07bb8c38d1f5387297b8a79930dc80f54ad8a8d8';
