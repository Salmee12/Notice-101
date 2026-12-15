import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Centred icon, title and message for a screen with nothing to list.
/// [action], [iconColor] and [tileColor] are for `ErrorView`.
class EmptyView extends StatelessWidget {
  const EmptyView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.iconColor,
    this.tileColor,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Color? iconColor;
  final Color? tileColor;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spacing = context.spacing;

    return Center(
      // Scrolls instead of overflowing on short screens or with large text.
      child: SingleChildScrollView(
        padding: EdgeInsets.all(spacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: spacing.iconTile,
              backgroundColor: tileColor ?? scheme.primaryContainer,
              child: Icon(
                icon,
                size: spacing.iconTile,
                color: iconColor ?? scheme.primary,
              ),
            ),
            SizedBox(height: spacing.lg),
            Text(
              title,
              style: theme.textTheme.titleSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: spacing.xs),
            Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (action != null) ...[SizedBox(height: spacing.lg), action!],
          ],
        ),
      ),
    );
  }
}
