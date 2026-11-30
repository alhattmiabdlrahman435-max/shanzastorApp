import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_theme.dart';

class TTextFormFieldTheme {
  TTextFormFieldTheme._();

  static InputDecorationThemeData get lightInputDecorationTheme =>
      AppTheme.lightTheme.inputDecorationTheme;

  static InputDecorationThemeData get darkInputDecorationTheme =>
      AppTheme.darkTheme.inputDecorationTheme;
}
