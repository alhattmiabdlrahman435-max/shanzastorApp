import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_typography.dart';

class TTextTheme {
  TTextTheme._();

  static TextTheme get lightTextTheme => AppTypography.textTheme(isDark: false);

  static TextTheme get darkTextTheme => AppTypography.textTheme(isDark: true);
}
