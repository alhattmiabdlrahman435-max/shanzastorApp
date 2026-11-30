import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_theme.dart';

/// Legacy wrapper delegating directly to centralized [AppTheme].
class TAppTheme {
  TAppTheme._();

  static const String fontFamily = AppTheme.fontFamily;

  static ThemeData get lightTheme => AppTheme.lightTheme;

  static ThemeData get darkTheme => AppTheme.darkTheme;
}
