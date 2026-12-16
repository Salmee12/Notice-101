import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notices_state.freezed.dart';

/// Everything the notices screen shows once the list has loaded.
/// Loading and load errors are handled by Riverpod's `AsyncValue` around it.
@freezed
abstract class NoticesState with _$NoticesState {
  const factory NoticesState({
    required List<Notice> notices,

    /// Notices with a read or unread save in flight. A second save for the
    /// same notice is ignored while its ID is here (double-tap guard).
    @Default(<String>{}) Set<String> savingIds,

    /// True while "Mark all read" is saving; blocks a second tap.
    @Default(false) bool isMarkingAll,

    /// The card opened in place, if any.
    String? expandedId,

    /// The last save that failed and was rolled back. The screen listens
    /// for a new value and shows the Retry snackbar.
    SaveFailure? lastFailure,
  }) = _NoticesState;
}

/// A rolled-back save. [noticeId] is null for "Mark all read"; [isRead] is
/// what the save tried to set.
///
/// Deliberately not freezed: equality is by identity, so two failures in a
/// row for the same notice are both reported to the screen.
final class SaveFailure {
  SaveFailure.one(String this.noticeId, {required this.isRead});

  SaveFailure.markAll() : noticeId = null, isRead = true;

  final String? noticeId;
  final bool isRead;

  bool get isMarkAll => noticeId == null;
}
