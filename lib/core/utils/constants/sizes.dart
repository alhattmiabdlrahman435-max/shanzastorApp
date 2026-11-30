import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';

/// Legacy spacing and sizing constants delegating to [AppSpacing] & [AppRadius].
class TSizes {
  TSizes._();

  // Padding and margin sizes
  static const double xs = AppSpacing.xs;
  static const double sm = AppSpacing.sm;
  static const double md = AppSpacing.lg;
  static const double lg = AppSpacing.xxl;
  static const double xl = AppSpacing.xxxl;

  // Icon sizes
  static const double iconXs = AppSpacing.iconXs;
  static const double iconSm = AppSpacing.iconSm;
  static const double iconMd = AppSpacing.iconMd;
  static const double iconLg = AppSpacing.iconLg;

  // Font sizes
  static const double fontSizeSm = 14.0;
  static const double fontSizeMd = 16.0;
  static const double fontSizeLg = 18.0;

  // Button sizes
  static const double buttonHeight = 16.0;
  static const double buttonRadius = AppRadius.button;
  static const double buttonWidth = 120.0;
  static const double buttonElevation = 0.0;

  // AppBar height
  static const double appBarHeight = AppSpacing.appBarHeight;

  // Image sizes
  static const double imageThumbSize = 80.0;

  // Default spacing between sections
  static const double defaultSpace = AppSpacing.lg;
  static const double spaceBtwItems = AppSpacing.md;
  static const double spaceBtwSections = AppSpacing.xxl;

  // Border radius
  static const double borderRadiusSm = AppRadius.xs;
  static const double borderRadiusMd = AppRadius.sm;
  static const double borderRadiusLg = AppRadius.md;

  // Divider height
  static const double dividerHeight = 1.0;

  // Product item dimensions
  static const double productImageSize = 120.0;
  static const double productImageRadius = AppRadius.lg;
  static const double productItemHeight = 160.0;

  // Input field
  static const double inputFieldHeight = AppSpacing.inputHeight;
  static const double inputFieldRadius = AppRadius.input;
  static const double spaceBtwInputFields = AppSpacing.formFieldGap;

  // Card sizes
  static const double cardRadiusLg = AppRadius.lg;
  static const double cardRadiusMd = AppRadius.md;
  static const double cardRadiusSm = AppRadius.sm;
  static const double cardRadiusXs = AppRadius.xs;
  static const double cardElevation = 0.0;

  // Image carousel height
  static const double imageCarouselHeight = 200.0;

  // Loading indicator size
  static const double loadingIndicatorSize = 36.0;

  // Padding With AppBarHeight
  static const paddingWithAppBarHeight = EdgeInsetsDirectional.only(
    top: AppSpacing.xxl,
    start: AppSpacing.lg,
    end: AppSpacing.lg,
    bottom: AppSpacing.xxl,
  );

  // Grid view spacing
  static const double gridViewSpacing = AppSpacing.md;
}
