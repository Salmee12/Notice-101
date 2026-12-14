import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_filter_viewmodel.g.dart';

/// The filter chips at the top of the list: All / Unread / Exams / Classes.
enum NoticeFilter { all, unread, exams, classes }

/// The selected filter chip.
@riverpod
class NoticeFilterViewModel extends _$NoticeFilterViewModel {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) => state = filter;
}
