import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/notices_providers.dart';
import '../../viewmodels/notices_viewmodel.dart';

/// Disabled when there is nothing left to mark.
class MarkAllReadButton extends ConsumerWidget {
  const MarkAllReadButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasUnread = ref.watch(unreadCountProvider) > 0;

    return TextButton(
      onPressed: hasUnread
          ? ref.read(noticesViewModelProvider.notifier).markAllRead
          : null,
      child: Text(context.tr('notices.mark_all_read')),
    );
  }
}
