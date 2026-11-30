import 'package:flutter/material.dart';

/// Border radius tokens across cards, buttons, inputs, chips, and sheets.
/// Follows Apple HIG (iOS 18) and Material 3 design standards.
class AppRadius {
  AppRadius._();

  static const double xs = 6.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double pill = 999.0;

  // ── Apple HIG Card Corner Radius Standards (iOS 18) ────────
  /// Apple small tags, pills, and discount chips (12.0 pt)
  static const double cardSmall = 12.0;

  /// Apple medium inner containers & thumbnail boxes (18.0 pt)
  static const double cardMedium = 18.0;

  /// Standard Apple iOS 18 card & platter radius (28.0 pt)
  static const double card = 28.0;

  /// Apple large hero cards, bottom sheets & modal platters (32.0 pt)
  static const double cardLarge = 32.0;

  /// Apple HIG Full Pill / Capsule shape for prominent buttons (100.0 pt)
  static const double buttonRadius = 100.0;

  // Semantic Radii
  static const double button = buttonRadius;
  static const double input = md;
  static const double badge = sm;
  static const double sheet = card;
  static const double dialog = card;

  static BorderRadius circular(double radius) => BorderRadius.circular(radius);
}
