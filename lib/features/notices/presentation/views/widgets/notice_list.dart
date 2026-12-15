import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/widgets/empty_view.dart';
import '../../providers/notices_providers.dart';
import '../../viewmodels/notice_filter_viewmodel.dart';
import '../../viewmodels/notices_state.dart';
import '../../viewmodels/notices_viewmodel.dart';
import 'notice_card.dart';

/// The notices for the selected chip, with pull to refresh. Empty lists can
/// be pulled too.
class NoticeList extends ConsumerWidget {
  const NoticeList({super.key, required this.state});

  final NoticesState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(visibleNoticesProvider);
    final viewModel = ref.read(noticesViewModelProvider.notifier);
    final spacing = context.spacing;
    final caughtUp =
        state.notices.isNotEmpty &&
        ref.watch(noticeFilterViewModelProvider) == NoticeFilter.unread;

    return RefreshIndicator(
      onRefresh: viewModel.refresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          if (notices.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyView(
                icon: caughtUp
                    ? Icons.done_all_rounded
                    : Icons.campaign_outlined,
                title: context.tr(
                  caughtUp ? 'states.caught_up_title' : 'states.empty_title',
                ),
                message: context.tr(
                  caughtUp
                      ? 'states.caught_up_message'
                      : 'states.empty_message',
                ),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.all(spacing.lg),
              sliver: SliverList.separated(
                itemCount: notices.length,
                separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
                itemBuilder: (_, index) {
                  final notice = notices[index];
                  return NoticeCard(
                    key: ValueKey(notice.id),
                    notice: notice,
                    isExpanded: notice.id == state.expandedId,
                    onTap: () => viewModel.toggle(notice.id),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
