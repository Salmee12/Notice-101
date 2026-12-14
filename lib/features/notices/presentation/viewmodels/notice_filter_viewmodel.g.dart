// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_filter_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The selected filter chip.

@ProviderFor(NoticeFilterViewModel)
const noticeFilterViewModelProvider = NoticeFilterViewModelProvider._();

/// The selected filter chip.
final class NoticeFilterViewModelProvider
    extends $NotifierProvider<NoticeFilterViewModel, NoticeFilter> {
  /// The selected filter chip.
  const NoticeFilterViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFilterViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFilterViewModelHash();

  @$internal
  @override
  NoticeFilterViewModel create() => NoticeFilterViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$noticeFilterViewModelHash() =>
    r'dbf443c780b990f56bec0449dba946aa7ca131f4';

/// The selected filter chip.

abstract class _$NoticeFilterViewModel extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
