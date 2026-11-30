import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_colors.dart';

// Legacy top-level aliases kept for backward compatibility.
const Color primaryRed = AppColors.error;
const Color primaryGreen = AppColors.success;
const Color primaryBlue = AppColors.primary;

const Color secondaryPurple = AppColors.textSecondaryLight;
const Color secondaryOlive = AppColors.success;
const Color secondaryOrange = AppColors.warning;
const Color secondarySkyBlue = AppColors.info;

const Color error = AppColors.error;
const Color success = AppColors.success;
const Color warning = AppColors.warning;
const Color info = AppColors.info;
const Color transparent = Colors.transparent;
const Color accentRedText = AppColors.error;

const Color lightPrimary = AppColors.primary;
const Color lightAccent = AppColors.accent;
const Color lightBackground = AppColors.backgroundLight;
const Color lightSurface = AppColors.surfaceLight;
const Color lightText = AppColors.textPrimaryLight;

const Color darkPrimary = AppColors.primaryDarkMode;
const Color darkAccent = AppColors.accent;
const Color darkBackground = AppColors.backgroundDark;
const Color darkSurface = AppColors.surfaceDark;
const Color darkText = AppColors.textPrimaryDark;

/// Legacy color wrapper delegating to centralized [AppColors] tokens.
class TColors {
  TColors._();

  // App theme colors
  static const Color primary = AppColors.primary;
  static const Color secondary = AppColors.secondary;
  static const Color accent = AppColors.accent;

  // Text colors
  static const Color textPrimary = AppColors.textPrimaryLight;
  static const Color textSecondary = AppColors.textSecondaryLight;
  static const Color textWhite = AppColors.white;

  // Background colors
  static const Color light = AppColors.surfaceSecondaryLight;
  static const Color dark = AppColors.surfaceDark;
  static const Color primaryBackground = AppColors.primarySoftLight;

  // Background Container colors
  static const Color lightContainer = AppColors.surfaceSecondaryLight;
  static Color darkContainer = AppColors.surfaceDark.withValues(alpha: 0.9);

  // Button colors
  static const Color buttonPrimary = AppColors.primary;
  static const Color buttonSecondary = AppColors.textSecondaryLight;
  static const Color buttonDisabled = AppColors.disabledBgLight;

  // Border colors
  static const Color borderPrimary = AppColors.borderStrongLight;
  static const Color borderSecondary = AppColors.borderLight;

  // Error and validation colors
  static const Color error = AppColors.error;
  static const Color success = AppColors.success;
  static const Color warning = AppColors.warning;
  static const Color info = AppColors.info;

  // Neutral Shades
  static const Color black = AppColors.backgroundDark;
  static const Color darkerGrey = AppColors.borderDark;
  static const Color darkGrey = AppColors.textSecondaryLight;
  static const Color grey = AppColors.borderLight;
  static const Color softGrey = AppColors.surfaceMutedLight;
  static const Color lightGrey = AppColors.surfaceSecondaryLight;
  static const Color white = AppColors.white;
}
