// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads the notices and owns every change to them.
///
/// Saves are optimistic: the UI changes at once, the save runs in the
/// background, and a failed save is rolled back with a [SaveFailure] for
/// the screen to offer Retry.

@ProviderFor(NoticesViewModel)
const noticesViewModelProvider = NoticesViewModelProvider._();

/// Loads the notices and owns every change to them.
///
/// Saves are optimistic: the UI changes at once, the save runs in the
/// background, and a failed save is rolled back with a [SaveFailure] for
/// the screen to offer Retry.
final class NoticesViewModelProvider
    extends $AsyncNotifierProvider<NoticesViewModel, NoticesState> {
  /// Loads the notices and owns every change to them.
  ///
  /// Saves are optimistic: the UI changes at once, the save runs in the
  /// background, and a failed save is rolled back with a [SaveFailure] for
  /// the screen to offer Retry.
  const NoticesViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesViewModelHash();

  @$internal
  @override
  NoticesViewModel create() => NoticesViewModel();
}

String _$noticesViewModelHash() => r'1606b62ac45884fa6acca626424f9781b54960fc';

/// Loads the notices and owns every change to them.
///
/// Saves are optimistic: the UI changes at once, the save runs in the
/// background, and a failed save is rolled back with a [SaveFailure] for
/// the screen to offer Retry.

abstract class _$NoticesViewModel extends $AsyncNotifier<NoticesState> {
  FutureOr<NoticesState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<NoticesState>, NoticesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticesState>, NoticesState>,
              AsyncValue<NoticesState>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
