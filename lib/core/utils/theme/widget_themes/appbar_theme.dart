import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_theme.dart';

class TAppBarTheme {
  TAppBarTheme._();

  static AppBarThemeData get lightAppBarTheme =>
      AppTheme.lightTheme.appBarTheme;

  static AppBarThemeData get darkAppBarTheme => AppTheme.darkTheme.appBarTheme;
}
