import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_theme.dart';

class TCheckboxTheme {
  TCheckboxTheme._();

  static CheckboxThemeData get lightCheckboxTheme =>
      AppTheme.lightTheme.checkboxTheme;

  static CheckboxThemeData get darkCheckboxTheme =>
      AppTheme.darkTheme.checkboxTheme;
}
