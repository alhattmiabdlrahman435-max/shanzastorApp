import 'package:flutter/material.dart';

/// Standardized motion durations and curves honoring system Reduce Motion.
class AppDurations {
  AppDurations._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 300);

  static const Curve standardCurve = Curves.easeInOutCubic;
  static const Curve decelerateCurve = Curves.easeOutCubic;

  /// Returns [Duration.zero] when accessibility Reduce Motion is enabled.
  static Duration effective(
    BuildContext context, [
    Duration duration = normal,
  ]) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return Duration.zero;
    }
    return duration;
  }
}
