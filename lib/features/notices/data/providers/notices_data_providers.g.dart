// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Kept alive so the mock server's in-memory read flags last for the
/// whole app session.

@ProviderFor(dio)
const dioProvider = DioProvider._();

/// Kept alive so the mock server's in-memory read flags last for the
/// whole app session.

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Kept alive so the mock server's in-memory read flags last for the
  /// whole app session.
  const DioProvider._()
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

String _$dioHash() => r'ec1c882d433ef74748eea99ab2667c2239133629';

/// The only provider the presentation layer reads from here. It is typed as
/// the domain contract, so callers never see the data classes.

@ProviderFor(noticesRepository)
const noticesRepositoryProvider = NoticesRepositoryProvider._();

/// The only provider the presentation layer reads from here. It is typed as
/// the domain contract, so callers never see the data classes.

final class NoticesRepositoryProvider
    extends
        $FunctionalProvider<
          NoticesRepository,
          NoticesRepository,
          NoticesRepository
        >
    with $Provider<NoticesRepository> {
  /// The only provider the presentation layer reads from here. It is typed as
  /// the domain contract, so callers never see the data classes.
  const NoticesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticesRepository create(Ref ref) {
    return noticesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesRepository>(value),
    );
  }
}

String _$noticesRepositoryHash() => r'cca2b82f6bc69be182e782781937796af4f857c7';
