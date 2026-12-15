import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'empty_view.dart';

/// A failed load, with a Retry button.
class ErrorView extends StatelessWidget {
  const ErrorView({
    super.key,
    required this.title,
    required this.message,
    required this.onRetry,
  });

  final String title;
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return EmptyView(
      icon: Icons.warning_amber_rounded,
      iconColor: Theme.of(context).colorScheme.error,
      tileColor: context.semanticColors.errorTile,
      title: title,
      message: message,
      action: FilledButton(
        onPressed: onRetry,
        child: Text(context.tr('states.retry')),
      ),
    );
  }
}
