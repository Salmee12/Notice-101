import '../entities/notice.dart';

/// What the app needs from a notice source. The data layer implements it;
/// the presentation layer only ever sees this contract.
///
/// Every method throws an [AppException] (from `core/errors`) on failure,
/// never a raw Dio or platform error.
abstract interface class NoticesRepository {
  /// All notices, newest first, with read flags already merged from local
  /// storage. Filtering (Unread, category) happens in the UI layer, so an
  /// optimistic change shows up in every filter at once.
  Future<List<Notice>> getNotices();

  /// Marks one notice as read on the server and in local storage.
  Future<void> markRead(String id);

  /// Marks one notice as unread on the server and in local storage.
  Future<void> markUnread(String id);

  /// Marks every notice as read on the server and in local storage.
  Future<void> markAllRead();
}
