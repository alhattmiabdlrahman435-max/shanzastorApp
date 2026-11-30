import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_theme.dart';

class TElevatedButtonTheme {
  TElevatedButtonTheme._();

  static ElevatedButtonThemeData get lightElevatedButtonTheme =>
      AppTheme.lightTheme.elevatedButtonTheme;

  static ElevatedButtonThemeData get darkElevatedButtonTheme =>
      AppTheme.darkTheme.elevatedButtonTheme;
}
