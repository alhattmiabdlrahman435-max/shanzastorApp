import 'package:flutter/material.dart';

/// 4px-based spacing and dimension tokens aligned with Apple HIG & Design System.
class AppSpacing {
  AppSpacing._();

  static const double xxs = 4.0;
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double xxxl = 32.0;

  // Semantic Layout Gaps
  static const double pageHorizontal = 16.0;
  static const double pageHorizontalWide = 20.0;
  static const double cardPadding = 16.0;
  static const double itemGap = 12.0;
  static const double groupGap = 16.0;
  static const double sectionGap = 24.0;
  static const double majorSectionGap = 32.0;
  static const double formFieldGap = 16.0;

  // Component Dimensions & Accessibility Targets
  static const double minTouchTarget = 44.0;
  static const double buttonHeight = 52.0;
  static const double inputHeight = 52.0;
  static const double appBarHeight = 56.0;
  static const double bottomNavHeight = 68.0;

  // Icon Sizes
  static const double iconXs = 14.0;
  static const double iconSm = 18.0;
  static const double iconMd = 22.0;
  static const double iconLg = 28.0;

  /// Responsive horizontal page padding (16px on compact phones, 20px on wider screens).
  static double horizontalFor(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= 414 ? pageHorizontalWide : pageHorizontal;
  }

  /// Standard horizontal & vertical padding for primary screens.
  static EdgeInsets pagePadding(BuildContext context) {
    final h = horizontalFor(context);
    return EdgeInsets.symmetric(horizontal: h, vertical: lg);
  }
}
