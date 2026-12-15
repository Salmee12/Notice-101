import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_text_styles.dart';

/// Light and dark [ThemeData] built from the brief's palette.
abstract final class AppTheme {
  static final ThemeData light = _build(_lightScheme, AppSemanticColors.light);

  static final ThemeData dark = _build(_darkScheme, AppSemanticColors.dark);

  static final ColorScheme _lightScheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.brand,
        brightness: Brightness.light,
      ).copyWith(
        primary: AppColors.brandDeep,
        onPrimary: AppColors.white,
        secondary: AppColors.brand,
        primaryContainer: AppColors.mist,
        onPrimaryContainer: AppColors.ink,
        surface: AppColors.white,
        onSurface: AppColors.ink,
        onSurfaceVariant: AppColors.slate,
        outline: AppColors.line,
        outlineVariant: AppColors.line,
        error: AppColors.alert,
        onError: AppColors.white,
        inverseSurface: AppColors.ink,
        onInverseSurface: AppColors.white,
      );

  static final ColorScheme _darkScheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.brand,
        brightness: Brightness.dark,
      ).copyWith(
        primary: AppColors.brandOnDark,
        onPrimary: AppColors.ink,
        secondary: AppColors.brandOnDark,
        primaryContainer: AppColors.inkRaised,
        onPrimaryContainer: AppColors.mist,
        surface: AppColors.inkDeep,
        onSurface: AppColors.mist,
        onSurfaceVariant: AppColors.mutedOnDark,
        outline: AppColors.lineDark,
        outlineVariant: AppColors.lineDark,
        error: AppColors.alertOnDark,
        onError: AppColors.ink,
        inverseSurface: AppColors.inkRaised,
        onInverseSurface: AppColors.mist,
      );

  static ThemeData _build(ColorScheme scheme, AppSemanticColors semantic) {
    const spacing = AppSpacing.regular;
    final textTheme = AppTextStyles.textTheme(scheme);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: scheme.surface,
      extensions: [spacing, semantic],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          textStyle: textTheme.labelLarge,
          shape: const StadiumBorder(),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surface,
        selectedColor: scheme.primary,
        labelStyle: textTheme.labelLarge?.copyWith(color: scheme.onSurface),
        secondaryLabelStyle: textTheme.labelLarge?.copyWith(
          color: scheme.onPrimary,
        ),
        side: BorderSide(color: scheme.outline),
        shape: const StadiumBorder(),
        showCheckmark: false,
        padding: EdgeInsets.symmetric(horizontal: spacing.xs),
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusMd),
          side: BorderSide(color: semantic.cardBorder),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: semantic.snackbarAction,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusSm),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: scheme.primary),
    );
  }
}

/// Short access to the theme extensions from any widget.
extension AppThemeContext on BuildContext {
  AppSpacing get spacing => Theme.of(this).extension<AppSpacing>()!;

  AppSemanticColors get semanticColors =>
      Theme.of(this).extension<AppSemanticColors>()!;
}
