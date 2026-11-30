import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_durations.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/theme/app_typography.dart';

/// Descriptor for a single destination inside [AppTabBar].
class AppTabBarItem {
  const AppTabBarItem({
    this.icon,
    required this.label,
    this.selectedIcon,
    this.iconBuilder,
    this.selectedIconBuilder,
    this.badgeCount = 0,
    this.showAttentionBadge = false,
    this.tooltip,
  }) : assert(
          icon != null || iconBuilder != null,
          'Either icon or iconBuilder must be provided',
        );

  final IconData? icon;
  final IconData? selectedIcon;
  final Widget Function(BuildContext context, Color color, double size)?
      iconBuilder;
  final Widget Function(BuildContext context, Color color, double size)?
      selectedIconBuilder;
  final String label;
  final int badgeCount;
  final bool showAttentionBadge;
  final String? tooltip;
}

/// Floating iOS HIG Liquid Glass tab bar for top-level app navigation.
///
/// Features:
/// - Translucent blurred Liquid Glass pill floating above bottom content.
/// - Filled selected symbols paired with short single-word labels.
/// - Frosted selection lens around the active tab (adaptive compact/regular).
/// - Red oval badge (`#DC2626`) with white text for critical notifications.
/// - Full RTL, Dark Mode, >=44px touch targets, and reduced-motion support.
class AppTabBar extends StatelessWidget {
  const AppTabBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.isMinimized = false,
    this.maxWidth = 560,
  });

  final List<AppTabBarItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool isMinimized;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = palette.isDark;
    final mediaWidth = MediaQuery.sizeOf(context).width;
    final isRegular = mediaWidth >= 600;
    final outerRadius = BorderRadius.circular(34);
    final innerHeight = isMinimized ? 48.0 : (isRegular ? 52.0 : 58.0);
    final animDuration = AppDurations.effective(context, AppDurations.fast);

    final glassGradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: isDark
          ? [
              palette.surfaceSecondary.withValues(alpha: 0.88),
              palette.surface.withValues(alpha: 0.82),
            ]
          : [
              Colors.white.withValues(alpha: 0.88),
              palette.surfaceSecondary.withValues(alpha: 0.82),
            ],
    );

    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.14)
        : palette.borderStrong.withValues(alpha: 0.72);
    final systemBottom = MediaQuery.viewPaddingOf(context).bottom;
    final bottomMargin = systemBottom > 0
        ? (systemBottom - 16.0).clamp(12.0, 20.0)
        : AppSpacing.sm;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xs,
        AppSpacing.lg,
        bottomMargin,
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        heightFactor: 1.0,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isRegular ? maxWidth : double.infinity,
          ),
          child: Semantics(
            container: true,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: outerRadius,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.42 : 0.10),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.24 : 0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: outerRadius,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.xs),
                    decoration: BoxDecoration(
                      gradient: glassGradient,
                      borderRadius: outerRadius,
                      border: Border.all(color: borderColor, width: 1.0),
                    ),
                    child: SizedBox(
                      height: innerHeight,
                      child: Row(
                        children: List.generate(items.length, (index) {
                          final item = items[index];
                          final isSelected = index == selectedIndex;
                          return Expanded(
                            child: _AppTabBarSlot(
                              item: item,
                              isSelected: isSelected,
                              isRegular: isRegular,
                              isMinimized: isMinimized,
                              duration: animDuration,
                              onTap: () {
                                if (!isSelected) {
                                  HapticFeedback.selectionClick();
                                }
                                onSelected(index);
                              },
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppTabBarSlot extends StatelessWidget {
  const _AppTabBarSlot({
    required this.item,
    required this.isSelected,
    required this.isRegular,
    required this.isMinimized,
    required this.duration,
    required this.onTap,
  });

  final AppTabBarItem item;
  final bool isSelected;
  final bool isRegular;
  final bool isMinimized;
  final Duration duration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = palette.isDark;
    final activeCapsuleColor = isSelected
        ? palette.primary.withValues(alpha: isDark ? 0.22 : 0.10)
        : Colors.transparent;
    final activeBorderColor = isSelected
        ? palette.primary.withValues(alpha: isDark ? 0.30 : 0.14)
        : Colors.transparent;
    final contentColor = isSelected ? palette.primary : palette.textSecondary;
    final builder = isSelected
        ? (item.selectedIconBuilder ?? item.iconBuilder)
        : item.iconBuilder;
    final iconData = isSelected ? (item.selectedIcon ?? item.icon) : item.icon;

    final iconWidget = _TabIconWithBadge(
      icon: iconData,
      iconBuilder: builder,
      color: contentColor,
      size: isMinimized ? 20 : 22,
      badgeCount: item.badgeCount,
      showAttentionBadge: item.showAttentionBadge,
    );

    final labelStyle = Theme.of(context).textTheme.labelSmall?.copyWith(
      color: contentColor,
      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
      height: 1.15,
    );

    final labelWidget = Text(
      item.label,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: labelStyle,
    );

    Widget child;
    if (isMinimized) {
      child = iconWidget;
    } else if (isRegular) {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          iconWidget,
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: FittedBox(fit: BoxFit.scaleDown, child: labelWidget),
          ),
        ],
      );
    } else {
      child = Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          iconWidget,
          const SizedBox(height: 2),
          Flexible(
            child: FittedBox(fit: BoxFit.scaleDown, child: labelWidget),
          ),
        ],
      );
    }

    final slot = Semantics(
      button: true,
      selected: isSelected,
      label: item.tooltip ?? item.label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(28),
          splashColor: palette.primary.withValues(alpha: 0.08),
          highlightColor: palette.primary.withValues(alpha: 0.05),
          child: AnimatedContainer(
            duration: duration,
            curve: Curves.easeOutCubic,
            constraints: const BoxConstraints(
              minWidth: AppSpacing.minTouchTarget,
              minHeight: AppSpacing.minTouchTarget,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: isRegular ? AppSpacing.md : AppSpacing.xs,
              vertical: isMinimized ? AppSpacing.xs : 5,
            ),
            decoration: BoxDecoration(
              color: activeCapsuleColor,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: activeBorderColor, width: 0.8),
            ),
            alignment: Alignment.center,
            child: child,
          ),
        ),
      ),
    );

    if (item.tooltip != null && item.tooltip!.isNotEmpty) {
      return Tooltip(message: item.tooltip!, child: slot);
    }
    return slot;
  }
}

class _TabIconWithBadge extends StatelessWidget {
  const _TabIconWithBadge({
    this.icon,
    this.iconBuilder,
    required this.color,
    required this.size,
    required this.badgeCount,
    required this.showAttentionBadge,
  });

  final IconData? icon;
  final Widget Function(BuildContext context, Color color, double size)?
      iconBuilder;
  final Color color;
  final double size;
  final int badgeCount;
  final bool showAttentionBadge;

  @override
  Widget build(BuildContext context) {
    final hasBadge = badgeCount > 0 || showAttentionBadge;
    final iconView = iconBuilder != null
        ? iconBuilder!(context, color, size)
        : Icon(icon ?? Icons.circle, color: color, size: size);

    if (!hasBadge) return iconView;

    final palette = context.palette;
    final badgeText = badgeCount > 99
        ? '99+'
        : (badgeCount > 0 ? '$badgeCount' : '!');

    return Stack(
      clipBehavior: Clip.none,
      children: [
        iconView,
        PositionedDirectional(
          top: -5,
          end: -10,
          child: Container(
            constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color: palette.error,
              borderRadius: BorderRadius.circular(AppRadius.pill),
              border: Border.all(
                color: palette.isDark ? palette.surfaceSecondary : Colors.white,
                width: 1.5,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              badgeText,
              textScaler: TextScaler.noScaling,
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontFamilyFallback: AppTypography.fontFallback,
                color: Colors.white,
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
                height: 1.0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
