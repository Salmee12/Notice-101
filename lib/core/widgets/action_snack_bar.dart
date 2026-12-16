import 'package:flutter/material.dart';

/// Replaces the current snackbar with [message] and one action.
void showActionSnackBar(
  BuildContext context, {
  required String message,
  required String actionLabel,
  required VoidCallback onAction,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        // Snackbars with an action otherwise stay until dismissed.
        persist: false,
        duration: const Duration(seconds: 6),
        content: Text(message),
        action: SnackBarAction(label: actionLabel, onPressed: onAction),
      ),
    );
}
