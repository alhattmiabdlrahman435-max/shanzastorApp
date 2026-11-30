import 'package:flutter/material.dart';

/// Multi-layered subtle ambient depth shadows conforming to Apple HIG & modern UI standards.
/// Produces a clean, elevated surface without muddy or harsh outlines.
class AppShadows {
  AppShadows._();

  /// Premium multi-layered subtle ambient card shadow (Apple HIG / Airbnb style)
  static List<BoxShadow> premiumCardShadow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isDark) {
      return [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.35),
          blurRadius: 14,
          spreadRadius: 0,
          offset: const Offset(0, 4),
        ),
      ];
    }
    return [
      BoxShadow(
        color: const Color(0xFF0F172A).withValues(alpha: 0.05),
        blurRadius: 14,
        spreadRadius: 0,
        offset: const Offset(0, 4),
      ),
      BoxShadow(
        color: const Color(0xFF0F172A).withValues(alpha: 0.02),
        blurRadius: 4,
        spreadRadius: 0,
        offset: const Offset(0, 1),
      ),
    ];
  }

  /// Floating overlay button shadow (e.g. wishlist button, floating filter pills)
  static List<BoxShadow> floatingButtonShadow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return [
      BoxShadow(
        color: isDark
            ? Colors.black.withValues(alpha: 0.40)
            : Colors.black.withValues(alpha: 0.12),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ];
  }

  /// Badge / tag glow shadow
  static List<BoxShadow> badgeGlow(Color color) {
    return [
      BoxShadow(
        color: color.withValues(alpha: 0.35),
        blurRadius: 8,
        offset: const Offset(0, 3),
      ),
    ];
  }

  /// Legacy single-layer shadow
  static final List<BoxShadow> cardLight = [
    BoxShadow(
      color: const Color(0xFF0F172A).withValues(alpha: 0.05),
      blurRadius: 14,
      spreadRadius: 0,
      offset: const Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> none = [];

  /// Adaptive card shadow for current theme
  static List<BoxShadow> cardFor(BuildContext context) {
    return premiumCardShadow(context);
  }
}
