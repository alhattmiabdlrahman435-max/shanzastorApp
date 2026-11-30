import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_shadows.dart';
import 'package:t_store/core/theme/app_spacing.dart';

/// Unified surface card with Apple HIG standards: 28.0 pt radius,
/// multi-layered subtle ambient depth, clean borders, and dark mode support.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.cardPadding),
    this.margin,
    this.borderRadius = AppRadius.card,
    this.backgroundColor,
    this.borderColor,
    this.showBorder = true,
    this.withShadow = true,
    this.onTap,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final Color? backgroundColor;
  final Color? borderColor;
  final bool showBorder;
  final bool withShadow;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final radius = BorderRadius.circular(borderRadius);
    final resolvedBg = backgroundColor ?? palette.surface;
    final resolvedBorder = borderColor ?? palette.border;

    Widget cardContent = Padding(padding: padding, child: child);

    if (onTap != null) {
      cardContent = Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          onTap: () {
            HapticFeedback.lightImpact();
            onTap?.call();
          },
          child: cardContent,
        ),
      );
    }

    Widget container = Container(
      margin: margin,
      decoration: BoxDecoration(
        color: resolvedBg,
        borderRadius: radius,
        border: showBorder ? Border.all(color: resolvedBorder) : null,
        boxShadow: withShadow ? AppShadows.cardFor(context) : null,
      ),
      child: ClipRRect(borderRadius: radius, child: cardContent),
    );

    if (semanticLabel != null) {
      container = Semantics(
        button: onTap != null,
        label: semanticLabel,
        child: container,
      );
    }

    return container;
  }
}
