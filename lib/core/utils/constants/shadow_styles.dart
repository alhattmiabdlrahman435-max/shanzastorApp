import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_shadows.dart';

/// Subtle card shadow styles delegating to [AppShadows].
class TShadowStyle {
  TShadowStyle._();

  static final BoxShadow verticalProductCardShadow = AppShadows.cardLight.first;
  static final BoxShadow horizontalProductCardShadow =
      AppShadows.cardLight.first;
}
