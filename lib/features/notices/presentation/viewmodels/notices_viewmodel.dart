import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/providers/notices_data_providers.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';
import 'notice_filter_viewmodel.dart';
import 'notices_state.dart';

part 'notices_viewmodel.g.dart';

/// Loads the notices and owns every change to them.
///
/// Saves are optimistic: the UI changes at once, the save runs in the
/// background, and a failed save is rolled back with a [SaveFailure] for
/// the screen to offer Retry.
@riverpod
class NoticesViewModel extends _$NoticesViewModel {
  NoticesRepository get _repository => ref.read(noticesRepositoryProvider);

  @override
  Future<NoticesState> build() async {
    // Close the open card when the chip changes: "Unread" keeps an open card
    // visible, so a read one opened under "All" would show up there.
    ref.listen(noticeFilterViewModelProvider, (_, _) {
      if (state case AsyncData(:final value)) {
        state = AsyncData(value.copyWith(expandedId: null));
      }
    });

    final notices = await ref.watch(noticesRepositoryProvider).getNotices();
    return NoticesState(notices: notices);
  }

  /// Error view's Retry: back to the skeleton and load again.
  void retry() => ref.invalidateSelf();

  /// Pull to refresh: the current list stays on screen while it reloads.
  Future<void> refresh() async {
    try {
      final notices = await _repository.getNotices();
      if (!ref.mounted) return;
      final latest = state.value ?? NoticesState(notices: notices);
      // The server may have answered before a running save reached it, so
      // keep what is on screen for those notices; the save itself still rolls
      // back on failure.
      final saving = {
        for (final n in latest.notices)
          if (latest.isMarkingAll || latest.savingIds.contains(n.id))
            n.id: n.isRead,
      };
      state = AsyncData(
        latest.copyWith(
          notices: [
            for (final n in notices)
              n.copyWith(isRead: saving[n.id] ?? n.isRead),
          ],
        ),
      );
    } catch (error, stack) {
      if (ref.mounted) state = AsyncError(error, stack);
    }
  }

  /// Tap on a card: open it in place and mark it read, or close it.
  /// Returns the save, so tests can wait for it.
  Future<void> toggle(String id) async {
    final current = state.value;
    if (current == null) return;

    final opening = current.expandedId != id;
    state = AsyncData(current.copyWith(expandedId: opening ? id : null));
    if (opening) await markRead(id);
  }

  /// Like [markUnread], returns true once saved, and false if it failed or
  /// there was nothing to do.
  Future<bool> markRead(String id) => _saveOne(id, isRead: true);

  Future<bool> markUnread(String id) => _saveOne(id, isRead: false);

  // shortcut: if an unread save and a "Mark all read" tapped during it both
  // fail, that notice shows unread until a refresh; queue saves if it matters.
  Future<bool> _saveOne(String id, {required bool isRead}) async {
    final current = state.value;
    if (current == null ||
        current.isMarkingAll ||
        current.savingIds.contains(id)) {
      return false;
    }
    final notice = current.notices.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead == isRead) return false;

    state = AsyncData(
      current.copyWith(
        notices: _setRead(current.notices, {id}, isRead: isRead),
        savingIds: {...current.savingIds, id},
      ),
    );

    SaveFailure? failure;
    try {
      await (isRead ? _repository.markRead(id) : _repository.markUnread(id));
    } catch (_) {
      failure = SaveFailure.one(id, isRead: isRead);
    }
    if (!ref.mounted) return false;

    // Work on the latest state, not the snapshot from before the save, so
    // changes made meanwhile are kept.
    final latest = state.value;
    // No longer listed as saving: "Mark all read" has saved it meanwhile.
    if (latest == null || !latest.savingIds.contains(id)) return false;
    state = AsyncData(
      latest.copyWith(
        notices: failure == null
            ? latest.notices
            : _setRead(latest.notices, {id}, isRead: !isRead),
        savingIds: {...latest.savingIds}..remove(id),
        lastFailure: failure ?? latest.lastFailure,
      ),
    );
    return failure == null;
  }

  Future<void> markAllRead() async {
    final current = state.value;
    if (current == null || current.isMarkingAll) return;
    final unreadIds = {
      for (final n in current.notices)
        if (!n.isRead) n.id,
    };
    if (unreadIds.isEmpty) return;

    state = AsyncData(
      current.copyWith(
        notices: _setRead(current.notices, unreadIds, isRead: true),
        isMarkingAll: true,
      ),
    );

    SaveFailure? failure;
    try {
      await _repository.markAllRead();
    } catch (_) {
      failure = SaveFailure.markAll();
    }
    if (!ref.mounted) return;

    final latest = state.value;
    if (latest == null) return;
    state = AsyncData(
      latest.copyWith(
        // Success covers every notice, even one whose own save failed or is
        // still running. Failure rolls back only what this call changed.
        notices: failure == null
            ? [for (final n in latest.notices) n.copyWith(isRead: true)]
            : _setRead(latest.notices, unreadIds, isRead: false),
        savingIds: failure == null ? {} : latest.savingIds,
        isMarkingAll: false,
        lastFailure: failure ?? latest.lastFailure,
      ),
    );
  }

  static List<Notice> _setRead(
    List<Notice> notices,
    Set<String> ids, {
    required bool isRead,
  }) => [
    for (final n in notices)
      if (ids.contains(n.id)) n.copyWith(isRead: isRead) else n,
  ];
}
