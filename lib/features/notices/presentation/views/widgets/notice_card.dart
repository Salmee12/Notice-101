import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/utils/time_ago.dart';
import '../../../domain/entities/notice.dart';
import '../../../domain/entities/notice_category.dart';

/// One notice. Tapping it opens the full text in place; swiping it left
/// marks it read or unread.
///
/// Unread shows as a bold title, a "New" label and a dot, so it never
/// depends on colour alone. Read notices fade back.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
    required this.onSwipe,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback onSwipe;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final spacing = context.spacing;
    final language = context.locale.languageCode;
    final time = timeAgo(context, notice.publishedAt);
    final category = context.tr('category.${notice.category.name}');

    final swipeLabel = context.tr(
      notice.isRead ? 'notices.mark_unread' : 'notices.mark_read',
    );

    final card = Card(
      clipBehavior: Clip.antiAlias,
      child: Semantics(
        button: true,
        expanded: isExpanded,
        // Screen reader users cannot swipe the card, so offer it as an action.
        customSemanticsActions: {
          CustomSemanticsAction(label: swipeLabel): onSwipe,
        },
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Opacity(
                      opacity: notice.isRead
                          ? context.semanticColors.readOpacity
                          : 1,
                      child: Container(
                        width: spacing.iconTile,
                        height: spacing.iconTile,
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: BorderRadius.circular(spacing.radiusSm),
                        ),
                        child: Icon(switch (notice.category) {
                          NoticeCategory.exams => Icons.assignment_outlined,
                          NoticeCategory.classes => Icons.videocam_outlined,
                          NoticeCategory.general => Icons.campaign_outlined,
                        }, color: scheme.secondary),
                      ),
                    ),
                    SizedBox(width: spacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notice.title(language),
                            style: notice.isRead
                                ? text.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: scheme.onSurfaceVariant,
                                  )
                                : text.titleSmall,
                          ),
                          SizedBox(height: spacing.xxs),
                          Text('$time · $category', style: text.bodySmall),
                          // shortcut: only shows there is a link, add
                          // url_launcher when the links are real.
                          if (notice.link != null)
                            Padding(
                              padding: EdgeInsets.only(top: spacing.xs),
                              child: Chip(
                                avatar: const Icon(Icons.attach_file),
                                label: Text(context.tr('notices.attachment')),
                                visualDensity: VisualDensity.compact,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (!notice.isRead) ...[
                      SizedBox(width: spacing.sm),
                      Icon(
                        Icons.circle,
                        size: spacing.sm,
                        color: scheme.secondary,
                      ),
                      SizedBox(width: spacing.xs),
                      Text(
                        context.tr('notices.new_label'),
                        style: text.labelLarge?.copyWith(color: scheme.primary),
                      ),
                    ],
                  ],
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  alignment: Alignment.topCenter,
                  child: isExpanded
                      ? Padding(
                          padding: EdgeInsets.only(top: spacing.md),
                          child: Text(
                            notice.body(language),
                            style: text.bodyMedium,
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return Dismissible(
      key: ValueKey(notice.id),
      direction: DismissDirection.endToStart,
      // Never really dismissed: the card slides back with its new state.
      confirmDismiss: (_) async {
        onSwipe();
        return false;
      },
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: EdgeInsets.symmetric(horizontal: spacing.lg),
        decoration: BoxDecoration(
          color: scheme.primaryContainer,
          borderRadius: BorderRadius.circular(spacing.radiusMd),
        ),
        child: Text(
          swipeLabel,
          style: text.labelLarge?.copyWith(color: scheme.onPrimaryContainer),
        ),
      ),
      child: card,
    );
  }
}
