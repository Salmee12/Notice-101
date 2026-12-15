import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/errors/app_exception.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/widgets/app_menu_button.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../viewmodels/notices_state.dart';
import '../../viewmodels/notices_viewmodel.dart';
import '../widgets/filter_chips_bar.dart';
import '../widgets/mark_all_read_button.dart';
import '../widgets/notice_list.dart';
import '../widgets/notice_skeleton_list.dart';
import '../widgets/unread_badge.dart';

/// The single notices screen: loading, error, empty or the list.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticesViewModelProvider);
    final spacing = context.spacing;
    // An error can still carry the old list, so check for it explicitly.
    final hasNotices =
        !notices.isLoading &&
        !notices.hasError &&
        (notices.value?.notices.isNotEmpty ?? false);

    ref.listen(noticesViewModelProvider.select((s) => s.value?.lastFailure), (
      _,
      failure,
    ) {
      if (failure != null) _showSaveFailed(context, ref, failure);
    });

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Flexible(
              child: Text(
                context.tr('notices.title'),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (hasNotices) ...[
              SizedBox(width: spacing.sm),
              const UnreadBadge(),
            ],
          ],
        ),
        actions: [
          if (hasNotices) const MarkAllReadButton(),
          const AppMenuButton(),
        ],
      ),
      body: SafeArea(
        child: notices.when(
          // Retry goes back to the skeleton instead of keeping the old error.
          skipLoadingOnRefresh: false,
          loading: () => const NoticeSkeletonList(),
          error: (error, _) => ErrorView(
            title: context.tr('states.error_title'),
            message: context.tr(
              error is AppException ? error.messageKey : 'failures.unknown',
            ),
            onRetry: ref.read(noticesViewModelProvider.notifier).retry,
          ),
          data: (state) => Column(
            children: [
              if (state.notices.isNotEmpty) const FilterChipsBar(),
              Expanded(child: NoticeList(state: state)),
            ],
          ),
        ),
      ),
    );
  }

  void _showSaveFailed(
    BuildContext context,
    WidgetRef ref,
    SaveFailure failure,
  ) {
    final viewModel = ref.read(noticesViewModelProvider.notifier);
    final id = failure.noticeId;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          // Snackbars with an action otherwise stay until dismissed.
          persist: false,
          duration: const Duration(seconds: 6),
          content: Text(
            context.tr(
              id == null
                  ? 'feedback.mark_all_read_failed'
                  : 'feedback.mark_read_failed',
            ),
          ),
          action: SnackBarAction(
            label: context.tr('feedback.retry'),
            onPressed: () =>
                id == null ? viewModel.markAllRead() : viewModel.markRead(id),
          ),
        ),
      );
  }
}
