import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../viewmodels/notice_filter_viewmodel.dart';

/// All / Unread / Exams / Classes.
class FilterChipsBar extends ConsumerWidget {
  const FilterChipsBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(noticeFilterViewModelProvider);
    final spacing = context.spacing;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: spacing.lg),
      child: Wrap(
        spacing: spacing.sm,
        children: [
          for (final filter in NoticeFilter.values)
            ChoiceChip(
              label: Text(
                context.tr(switch (filter) {
                  NoticeFilter.all => 'filters.all',
                  NoticeFilter.unread => 'filters.unread',
                  NoticeFilter.exams => 'category.exams',
                  NoticeFilter.classes => 'category.classes',
                }),
              ),
              selected: filter == selected,
              onSelected: (_) => ref
                  .read(noticeFilterViewModelProvider.notifier)
                  .select(filter),
            ),
        ],
      ),
    );
  }
}
