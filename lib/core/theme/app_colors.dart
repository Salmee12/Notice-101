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

  /// Darker [brand] for text and filled controls: [brand] on white is only
  /// 3.7:1, below the 4.5:1 accessibility minimum. This is 5.4:1.
  static const Color brandDeep = Color(0xFF0E7490);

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
    required this.cardBorder,
    required this.snackbarAction,
    required this.errorTile,
    required this.readOpacity,
  });

  /// Placeholder bars shown while loading.
  final Color skeleton;

  /// Outline of notice cards.
  final Color cardBorder;

  /// Action text on the dark snackbar (e.g. RETRY).
  final Color snackbarAction;

  /// Soft circle behind the error icon.
  final Color errorTile;

  /// Opacity of a read notice's icon. Its text fades through
  /// `onSurfaceVariant` instead, which stays readable.
  final double readOpacity;

  static const light = AppSemanticColors(
    skeleton: AppColors.skeletonLight,
    cardBorder: AppColors.line,
    snackbarAction: AppColors.amber,
    errorTile: Color(0xFFFBE4E2),
    readOpacity: 0.55,
  );

  static const dark = AppSemanticColors(
    skeleton: AppColors.inkRaised,
    cardBorder: AppColors.lineDark,
    snackbarAction: AppColors.amber,
    errorTile: Color(0xFF3A1F24),
    readOpacity: 0.5,
  );

  @override
  AppSemanticColors copyWith({
    Color? skeleton,
    Color? cardBorder,
    Color? snackbarAction,
    Color? errorTile,
    double? readOpacity,
  }) {
    return AppSemanticColors(
      skeleton: skeleton ?? this.skeleton,
      cardBorder: cardBorder ?? this.cardBorder,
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
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
      errorTile: Color.lerp(errorTile, other.errorTile, t)!,
      readOpacity: readOpacity + (other.readOpacity - readOpacity) * t,
    );
  }
}
