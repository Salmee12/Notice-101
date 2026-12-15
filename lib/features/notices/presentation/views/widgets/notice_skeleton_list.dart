import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';

/// Grey placeholder rows shown while the notices load.
class NoticeSkeletonList extends StatelessWidget {
  const NoticeSkeletonList({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    Widget block({double? width, required double height}) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.semanticColors.skeleton,
        borderRadius: BorderRadius.circular(spacing.radiusSm),
      ),
    );

    return Semantics(
      label: context.tr('a11y.loading'),
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(spacing.lg),
        itemCount: 6,
        separatorBuilder: (_, _) => SizedBox(height: spacing.xl),
        itemBuilder: (_, _) => Row(
          children: [
            block(width: spacing.iconTile, height: spacing.iconTile),
            SizedBox(width: spacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  block(height: spacing.md),
                  SizedBox(height: spacing.sm),
                  FractionallySizedBox(
                    widthFactor: 0.6,
                    child: block(height: spacing.md),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
