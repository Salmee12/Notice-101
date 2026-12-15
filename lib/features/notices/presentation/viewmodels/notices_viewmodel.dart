import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/providers/notices_data_providers.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';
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
      // keep those notices read; the save itself still rolls back on failure.
      final saving = latest.isMarkingAll
          ? {for (final n in notices) n.id}
          : latest.savingIds;
      state = AsyncData(
        latest.copyWith(notices: _setRead(notices, saving, isRead: true)),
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

  /// Also used by the snackbar's Retry.
  Future<void> markRead(String id) async {
    final current = state.value;
    if (current == null || current.savingIds.contains(id)) return;
    final notice = current.notices.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead) return;

    state = AsyncData(
      current.copyWith(
        notices: _setRead(current.notices, {id}, isRead: true),
        savingIds: {...current.savingIds, id},
      ),
    );

    SaveFailure? failure;
    try {
      await _repository.markRead(id);
    } catch (_) {
      failure = SaveFailure.markRead(id);
    }
    if (!ref.mounted) return;

    // Work on the latest state, not the snapshot from before the save, so
    // changes made meanwhile are kept.
    final latest = state.value;
    if (latest == null) return;
    state = AsyncData(
      latest.copyWith(
        notices: failure == null
            ? latest.notices
            : _setRead(latest.notices, {id}, isRead: false),
        savingIds: {...latest.savingIds}..remove(id),
        lastFailure: failure ?? latest.lastFailure,
      ),
    );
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
        // Roll back only the notices this call changed.
        notices: failure == null
            ? latest.notices
            : _setRead(latest.notices, unreadIds, isRead: false),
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
