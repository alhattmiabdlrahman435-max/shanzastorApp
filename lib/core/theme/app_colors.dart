import 'package:flutter/material.dart';

/// Centralized color tokens for TStore inspired by authentic Yemeni cultural heritage
/// and modern premium e-commerce standards.
///
/// Light mode:
/// - Primary: #654321 (Deep Yemeni Earth & Antique Roast Coffee)
/// - Secondary: #A64B35 (Yemeni Terracotta & Mountain Fortress Clay)
/// - Accent: #C39A45 (Antique Yemeni Gold & Sana'ani Amber / Ochre)
/// - Background: #FAF8F3 (Warm Yemeni Ivory / Alabaster Plaster)
/// - Surface: #FFFFFF (Crisp White Card Canvas)
/// - Text Primary: #252525 (Deep Charcoal)
/// - Text Secondary: #77716A (Warm Slate Ochre)
/// - Border: #EAE5DC (Subtle Alabaster Hairline)
/// - Success: #27865B (Yemeni Jade Green)
/// - Error: #D64545 (Yemeni Pomegranate Red)
class AppColors {
  AppColors._();

  // Brand & Accent (Yemeni Heritage Palette)
  static const Color primary = Color(0xFF654321);
  static const Color primaryDarkMode = Color(0xFFC39A45); // Antique gold for dark contrast
  static const Color primarySoftLight = Color(0xFFF3ECE4);
  static const Color primarySoftDark = Color(0x26C39A45);

  static const Color secondary = Color(0xFFA64B35);
  static const Color secondaryDarkMode = Color(0xFFD4735B);
  static const Color secondarySoftLight = Color(0xFFFBF0ED);
  static const Color secondarySoftDark = Color(0x26A64B35);

  static const Color accent = Color(0xFFC39A45);
  static const Color accentDarkMode = Color(0xFFD8B263);
  static const Color accentSoftLight = Color(0xFFFDF8EE);
  static const Color accentSoftDark = Color(0x26C39A45);

  // Neutral Constants
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF1E1915);
  static const Color transparent = Colors.transparent;

  // Light Mode Surfaces & Neutrals
  static const Color backgroundLight = Color(0xFFFAF8F3);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceSecondaryLight = Color(0xFFF5F0E8);
  static const Color surfaceMutedLight = Color(0xFFECE6DC);
  static const Color textPrimaryLight = Color(0xFF252525);
  static const Color textSecondaryLight = Color(0xFF77716A);
  static const Color textTertiaryLight = Color(0xFFA09990);
  static const Color borderLight = Color(0xFFEAE5DC);
  static const Color borderStrongLight = Color(0xFFD6CEBF);

  // Dark Mode Surfaces & Neutrals (Deep Coffee Bean & Sana'ani Night)
  static const Color backgroundDark = Color(0xFF181411);
  static const Color surfaceDark = Color(0xFF241F1A);
  static const Color surfaceSecondaryDark = Color(0xFF1F1A16);
  static const Color surfaceMutedDark = Color(0xFF332B24);
  static const Color textPrimaryDark = Color(0xFFFAF6F0);
  static const Color textSecondaryDark = Color(0xFFAFA79D);
  static const Color textTertiaryDark = Color(0xFF7C746A);
  static const Color borderDark = Color(0xFF3B332A);
  static const Color borderStrongDark = Color(0xFF4F4439);

  // Semantic Colors (Light)
  static const Color success = Color(0xFF27865B);
  static const Color successSoftLight = Color(0xFFEEF7F2);
  static const Color warning = Color(0xFFC39A45);
  static const Color warningSoftLight = Color(0xFFFDF8EE);
  static const Color error = Color(0xFFD64545);
  static const Color errorSoftLight = Color(0xFFFDF0F0);
  static const Color info = Color(0xFF3B729F);
  static const Color infoSoftLight = Color(0xFFEFF5F9);

  // Semantic Colors (Dark)
  static const Color successDark = Color(0xFF34A873);
  static const Color successSoftDark = Color(0x2634A873);
  static const Color warningDark = Color(0xFFD8B263);
  static const Color warningSoftDark = Color(0x26D8B263);
  static const Color errorDark = Color(0xFFE55C5C);
  static const Color errorSoftDark = Color(0x26E55C5C);
  static const Color infoDark = Color(0xFF5A94C4);
  static const Color infoSoftDark = Color(0x265A94C4);

  // Disabled States
  static const Color disabledBgLight = Color(0xFFECE6DC);
  static const Color disabledFgLight = Color(0xFFA09990);
  static const Color disabledBgDark = Color(0xFF3B332A);
  static const Color disabledFgDark = Color(0xFF7C746A);

  /// Resolves the adaptive palette for [context].
  static AppPalette of(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? AppPalette.dark : AppPalette.light;
  }
}

/// Resolved light or dark color palette to avoid ad-hoc ternary checks.
@immutable
class AppPalette {
  const AppPalette({
    required this.isDark,
    required this.primary,
    required this.primarySoft,
    required this.secondary,
    required this.secondarySoft,
    required this.accent,
    required this.accentSoft,
    required this.background,
    required this.surface,
    required this.surfaceSecondary,
    required this.surfaceMuted,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.border,
    required this.borderStrong,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.error,
    required this.errorSoft,
    required this.info,
    required this.infoSoft,
    required this.disabledBg,
    required this.disabledFg,
  });

  final bool isDark;
  final Color primary;
  final Color primarySoft;
  final Color secondary;
  final Color secondarySoft;
  final Color accent;
  final Color accentSoft;
  final Color background;
  final Color surface;
  final Color surfaceSecondary;
  final Color surfaceMuted;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color border;
  final Color borderStrong;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color error;
  final Color errorSoft;
  final Color info;
  final Color infoSoft;
  final Color disabledBg;
  final Color disabledFg;

  static const AppPalette light = AppPalette(
    isDark: false,
    primary: AppColors.primary,
    primarySoft: AppColors.primarySoftLight,
    secondary: AppColors.secondary,
    secondarySoft: AppColors.secondarySoftLight,
    accent: AppColors.accent,
    accentSoft: AppColors.accentSoftLight,
    background: AppColors.backgroundLight,
    surface: AppColors.surfaceLight,
    surfaceSecondary: AppColors.surfaceSecondaryLight,
    surfaceMuted: AppColors.surfaceMutedLight,
    textPrimary: AppColors.textPrimaryLight,
    textSecondary: AppColors.textSecondaryLight,
    textTertiary: AppColors.textTertiaryLight,
    border: AppColors.borderLight,
    borderStrong: AppColors.borderStrongLight,
    success: AppColors.success,
    successSoft: AppColors.successSoftLight,
    warning: AppColors.warning,
    warningSoft: AppColors.warningSoftLight,
    error: AppColors.error,
    errorSoft: AppColors.errorSoftLight,
    info: AppColors.info,
    infoSoft: AppColors.infoSoftLight,
    disabledBg: AppColors.disabledBgLight,
    disabledFg: AppColors.disabledFgLight,
  );

  static const AppPalette dark = AppPalette(
    isDark: true,
    primary: AppColors.primaryDarkMode,
    primarySoft: AppColors.primarySoftDark,
    secondary: AppColors.secondaryDarkMode,
    secondarySoft: AppColors.secondarySoftDark,
    accent: AppColors.accentDarkMode,
    accentSoft: AppColors.accentSoftDark,
    background: AppColors.backgroundDark,
    surface: AppColors.surfaceDark,
    surfaceSecondary: AppColors.surfaceSecondaryDark,
    surfaceMuted: AppColors.surfaceMutedDark,
    textPrimary: AppColors.textPrimaryDark,
    textSecondary: AppColors.textSecondaryDark,
    textTertiary: AppColors.textTertiaryDark,
    border: AppColors.borderDark,
    borderStrong: AppColors.borderStrongDark,
    success: AppColors.successDark,
    successSoft: AppColors.successSoftDark,
    warning: AppColors.warningDark,
    warningSoft: AppColors.warningSoftDark,
    error: AppColors.errorDark,
    errorSoft: AppColors.errorSoftDark,
    info: AppColors.infoDark,
    infoSoft: AppColors.infoSoftDark,
    disabledBg: AppColors.disabledBgDark,
    disabledFg: AppColors.disabledFgDark,
  );
}

/// Shorthand access to the resolved [AppPalette] from any [BuildContext].
extension AppPaletteContextExtension on BuildContext {
  AppPalette get palette => AppColors.of(this);
}
