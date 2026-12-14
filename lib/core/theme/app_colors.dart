import 'package:flutter/material.dart';

/// Raw brand palette from the design brief.
///
/// Widgets must NOT use these directly: read colours from
/// `Theme.of(context).colorScheme` or [AppSemanticColors] instead, so light
/// and dark mode both work.
abstract final class AppColors {
  // Brief palette.
  static const Color brand = Color(0xFF0891B2);
  static const Color mist = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color alert = Color(0xFFE5484D);

  // Supporting tones derived from the palette.
  static const Color white = Color(0xFFFFFFFF);
  static const Color slate = Color(0xFF5B6B75);
  static const Color line = Color(0xFFDCE3E8);
  static const Color skeletonLight = Color(0xFFDDE3EB);
  static const Color amber = Color(0xFFF5A524);

  // Dark mode counterparts.
  static const Color brandOnDark = Color(0xFF38BDD8);
  static const Color inkDeep = Color(0xFF0A1A22);
  static const Color inkRaised = Color(0xFF132D3A);
  static const Color lineDark = Color(0xFF24414F);
  static const Color mutedOnDark = Color(0xFF9DB3BE);
  static const Color alertOnDark = Color(0xFFFF6B6F);
}

/// Colours with a meaning in this app that [ColorScheme] has no slot for.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.skeleton,
    required this.iconTile,
    required this.cardBorder,
    required this.unreadAccent,
    required this.snackbarAction,
    required this.errorTile,
    required this.readOpacity,
  });

  /// Placeholder bars shown while loading.
  final Color skeleton;

  /// Background of the small category icon tile on each card.
  final Color iconTile;

  /// Outline of notice cards.
  final Color cardBorder;

  /// "New" label and unread dot.
  final Color unreadAccent;

  /// Action text on the dark snackbar (e.g. RETRY).
  final Color snackbarAction;

  /// Soft circle behind the error icon.
  final Color errorTile;

  /// Opacity applied to read notices so they fade back.
  final double readOpacity;

  static const light = AppSemanticColors(
    skeleton: AppColors.skeletonLight,
    iconTile: AppColors.mist,
    cardBorder: AppColors.line,
    unreadAccent: AppColors.brand,
    snackbarAction: AppColors.amber,
    errorTile: Color(0xFFFBE4E2),
    readOpacity: 0.55,
  );

  static const dark = AppSemanticColors(
    skeleton: AppColors.inkRaised,
    iconTile: AppColors.inkRaised,
    cardBorder: AppColors.lineDark,
    unreadAccent: AppColors.brandOnDark,
    snackbarAction: AppColors.amber,
    errorTile: Color(0xFF3A1F24),
    readOpacity: 0.5,
  );

  @override
  AppSemanticColors copyWith({
    Color? skeleton,
    Color? iconTile,
    Color? cardBorder,
    Color? unreadAccent,
    Color? snackbarAction,
    Color? errorTile,
    double? readOpacity,
  }) {
    return AppSemanticColors(
      skeleton: skeleton ?? this.skeleton,
      iconTile: iconTile ?? this.iconTile,
      cardBorder: cardBorder ?? this.cardBorder,
      unreadAccent: unreadAccent ?? this.unreadAccent,
      snackbarAction: snackbarAction ?? this.snackbarAction,
      errorTile: errorTile ?? this.errorTile,
      readOpacity: readOpacity ?? this.readOpacity,
    );
  }

  @override
  AppSemanticColors lerp(AppSemanticColors? other, double t) {
    if (other == null) return this;
    return AppSemanticColors(
      skeleton: Color.lerp(skeleton, other.skeleton, t)!,
      iconTile: Color.lerp(iconTile, other.iconTile, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      unreadAccent: Color.lerp(unreadAccent, other.unreadAccent, t)!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
      errorTile: Color.lerp(errorTile, other.errorTile, t)!,
      readOpacity: readOpacity + (other.readOpacity - readOpacity) * t,
    );
  }
}
