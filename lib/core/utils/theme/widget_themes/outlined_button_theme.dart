import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_theme.dart';

class TOutlinedButtonTheme {
  TOutlinedButtonTheme._();

  static OutlinedButtonThemeData get lightOutlinedButtonTheme =>
      AppTheme.lightTheme.outlinedButtonTheme;

  static OutlinedButtonThemeData get darkOutlinedButtonTheme =>
      AppTheme.darkTheme.outlinedButtonTheme;
}
