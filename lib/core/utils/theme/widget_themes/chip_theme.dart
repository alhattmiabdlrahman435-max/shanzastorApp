import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_theme.dart';

class TChipTheme {
  TChipTheme._();

  static ChipThemeData get lightChipTheme => AppTheme.lightTheme.chipTheme;

  static ChipThemeData get darkChipTheme => AppTheme.darkTheme.chipTheme;
}
