import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';
import '../viewmodels/notice_filter_viewmodel.dart';
import '../viewmodels/notices_viewmodel.dart';

part 'notices_providers.g.dart';

/// Number for the unread badge. Recomputed whenever a notice changes, so it
/// counts down the moment a card is opened.
@riverpod
int unreadCount(Ref ref) {
  final notices = ref.watch(noticesViewModelProvider).value?.notices;
  return notices?.where((n) => !n.isRead).length ?? 0;
}

/// The notices for the selected filter chip.
///
/// Under "Unread", the opened card stays visible after it is marked read;
/// otherwise it would vanish the instant it is tapped.
@riverpod
List<Notice> visibleNotices(Ref ref) {
  final filter = ref.watch(noticeFilterViewModelProvider);
  final state = ref.watch(noticesViewModelProvider).value;
  if (state == null) return const [];

  return [
    for (final n in state.notices)
      if (switch (filter) {
        NoticeFilter.all => true,
        NoticeFilter.unread => !n.isRead || n.id == state.expandedId,
        NoticeFilter.exams => n.category == NoticeCategory.exams,
        NoticeFilter.classes => n.category == NoticeCategory.classes,
      })
        n,
  ];
}
