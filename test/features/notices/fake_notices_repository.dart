import 'dart:async';

import 'package:notice_101/core/errors/app_exception.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';

/// A repository whose saves wait on [gate] and fail when [failSaves] is set,
/// so a test can look at the screen state while a save is still running.
class FakeNoticesRepository implements NoticesRepository {
  FakeNoticesRepository(this.notices);

  final List<Notice> notices;

  /// Late, so it is created inside the test: a completer made in `setUp`
  /// belongs to the real clock and never finishes under a widget test's.
  late Completer<void> gate = Completer<void>();
  bool failSaves = false;
  bool failLoads = false;
  int saveCalls = 0;

  @override
  Future<List<Notice>> getNotices() async {
    if (failLoads) throw const NetworkException();
    return notices;
  }

  @override
  Future<void> markRead(String id) => _save();

  @override
  Future<void> markUnread(String id) => _save();

  @override
  Future<void> markAllRead() => _save();

  Future<void> _save() async {
    saveCalls++;
    await gate.future;
    if (failSaves) throw const ServerException();
  }
}

Notice notice(
  String id, {
  bool isRead = false,
  NoticeCategory category = NoticeCategory.general,
  String? link,
}) => Notice(
  id: id,
  category: category,
  titleEn: 'Title $id',
  titleBn: 'শিরোনাম $id',
  bodyEn: 'Body $id',
  bodyBn: 'বিবরণ $id',
  publishedAt: DateTime(2026, 12, 14),
  isRead: isRead,
  link: link,
);
