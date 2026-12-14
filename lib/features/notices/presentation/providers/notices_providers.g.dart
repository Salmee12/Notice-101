// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Number for the unread badge. Recomputed whenever a notice changes, so it
/// counts down the moment a card is opened.

@ProviderFor(unreadCount)
const unreadCountProvider = UnreadCountProvider._();

/// Number for the unread badge. Recomputed whenever a notice changes, so it
/// counts down the moment a card is opened.

final class UnreadCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Number for the unread badge. Recomputed whenever a notice changes, so it
  /// counts down the moment a card is opened.
  const UnreadCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$unreadCountHash() => r'08e25fd0c3b5d308143db477f05a800e22a40fbc';

/// The notices for the selected filter chip.
///
/// Under "Unread", the opened card stays visible after it is marked read;
/// otherwise it would vanish the instant it is tapped.

@ProviderFor(visibleNotices)
const visibleNoticesProvider = VisibleNoticesProvider._();

/// The notices for the selected filter chip.
///
/// Under "Unread", the opened card stays visible after it is marked read;
/// otherwise it would vanish the instant it is tapped.

final class VisibleNoticesProvider
    extends $FunctionalProvider<List<Notice>, List<Notice>, List<Notice>>
    with $Provider<List<Notice>> {
  /// The notices for the selected filter chip.
  ///
  /// Under "Unread", the opened card stays visible after it is marked read;
  /// otherwise it would vanish the instant it is tapped.
  const VisibleNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visibleNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visibleNoticesHash();

  @$internal
  @override
  $ProviderElement<List<Notice>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Notice> create(Ref ref) {
    return visibleNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Notice> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Notice>>(value),
    );
  }
}

String _$visibleNoticesHash() => r'b93d40abf5b2b5d3b9dc323f14fc9b2a24c19f5a';
