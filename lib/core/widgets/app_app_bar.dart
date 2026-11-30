import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

/// Unified iOS-aligned app bar with RTL-aware back navigation,
/// minimum 44x44 touch targets, and semantic tooltips.
class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.showBackButton = false,
    this.leadingIcon,
    this.leadingTooltip,
    this.onLeadingPressed,
    this.actions,
    this.centerTitle = false,
    this.padding = EdgeInsets.zero,
    this.foregroundColor,
    this.backgroundColor,
    this.bottom,
  });

  final String? title;
  final Widget? titleWidget;
  final bool showBackButton;
  final IconData? leadingIcon;
  final String? leadingTooltip;
  final VoidCallback? onLeadingPressed;
  final List<Widget>? actions;
  final bool centerTitle;
  final EdgeInsetsGeometry padding;
  final Color? foregroundColor;
  final Color? backgroundColor;
  final PreferredSizeWidget? bottom;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isRtl = context.isRtl;
    final l10n = context.l10n;
    final resolvedFg = foregroundColor ?? palette.textPrimary;

    Widget? leading;
    if (showBackButton) {
      leading = IconButton(
        tooltip: l10n.backButtonTooltip,
        onPressed: onLeadingPressed ?? () => Navigator.of(context).maybePop(),
        icon: Icon(
          isRtl ? Iconsax.arrow_right_3 : Iconsax.arrow_left,
          color: resolvedFg,
          size: AppSpacing.iconMd,
        ),
      );
    } else if (leadingIcon != null) {
      leading = IconButton(
        tooltip: leadingTooltip,
        onPressed: onLeadingPressed,
        icon: Icon(leadingIcon, color: resolvedFg, size: AppSpacing.iconMd),
      );
    }

    final resolvedTitle =
        titleWidget ??
        (title != null
            ? Text(
                title!,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: resolvedFg),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            : null);

    return Padding(
      padding: padding,
      child: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: backgroundColor ?? Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: centerTitle,
        leading: leading,
        title: resolvedTitle,
        actions: actions,
        bottom: bottom,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
    AppSpacing.appBarHeight + (bottom?.preferredSize.height ?? 0),
  );
}
