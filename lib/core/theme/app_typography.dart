import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_colors.dart';

/// Unified typography scale using bundled GoogleSans (Latin & digits)
/// with GretaArabic fallback for Arabic glyphs.
class AppTypography {
  AppTypography._();

  static const String fontFamily = 'GoogleSans';
  static const List<String> fontFallback = ['GretaArabic'];

  static TextTheme textTheme({required bool isDark}) {
    final primary = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondary = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;

    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 30.0,
        fontWeight: FontWeight.w700,
        color: primary,
        height: 1.25,
      ),
      headlineLarge: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 28.0,
        fontWeight: FontWeight.w700,
        color: primary,
        height: 1.28,
      ),
      headlineMedium: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 24.0,
        fontWeight: FontWeight.w700,
        color: primary,
        height: 1.32,
      ),
      headlineSmall: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 20.0,
        fontWeight: FontWeight.w600,
        color: primary,
        height: 1.35,
      ),
      titleLarge: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 17.0,
        fontWeight: FontWeight.w600,
        color: primary,
        height: 1.35,
      ),
      titleMedium: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 16.0,
        fontWeight: FontWeight.w500,
        color: primary,
        height: 1.4,
      ),
      titleSmall: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 14.0,
        fontWeight: FontWeight.w500,
        color: primary,
        height: 1.4,
      ),
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 16.0,
        fontWeight: FontWeight.w500,
        color: primary,
        height: 1.45,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 14.0,
        fontWeight: FontWeight.w400,
        color: primary,
        height: 1.45,
      ),
      bodySmall: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 13.0,
        fontWeight: FontWeight.w400,
        color: secondary,
        height: 1.4,
      ),
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 14.0,
        fontWeight: FontWeight.w600,
        color: primary,
        height: 1.3,
      ),
      labelMedium: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 12.0,
        fontWeight: FontWeight.w500,
        color: secondary,
        height: 1.3,
      ),
      labelSmall: TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 12.0,
        fontWeight: FontWeight.w400,
        color: secondary,
        height: 1.25,
      ),
    );
  }
}
