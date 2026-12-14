import 'package:flutter/material.dart';

/// Text scale for the app, coloured from the active [ColorScheme].
///
/// Roles used across the app:
/// - [TextTheme.titleLarge]: screen header ("Notices")
/// - [TextTheme.titleSmall]: notice title, state titles
/// - [TextTheme.bodyMedium]: notice body, state messages
/// - [TextTheme.bodySmall]: meta line ("2 h ago · Exams")
/// - [TextTheme.labelLarge]: buttons, chips, "New" label
abstract final class AppTextStyles {
  static TextTheme textTheme(ColorScheme scheme) {
    final base = Typography.material2021(platform: TargetPlatform.android)
        .englishLike
        .apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);

    return base.copyWith(
      titleLarge: base.titleLarge?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.25,
      ),
      titleSmall: base.titleSmall?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        height: 1.3,
      ),
      bodyMedium: base.bodyMedium?.copyWith(fontSize: 14, height: 1.45),
      bodySmall: base.bodySmall?.copyWith(
        fontSize: 12.5,
        height: 1.35,
        color: scheme.onSurfaceVariant,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
