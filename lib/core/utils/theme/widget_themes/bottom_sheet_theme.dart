import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_theme.dart';

class TBottomSheetTheme {
  TBottomSheetTheme._();

  static BottomSheetThemeData get lightBottomSheetTheme =>
      AppTheme.lightTheme.bottomSheetTheme;

  static BottomSheetThemeData get darkBottomSheetTheme =>
      AppTheme.darkTheme.bottomSheetTheme;
}
