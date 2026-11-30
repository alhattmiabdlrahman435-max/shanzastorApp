import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';

/// Visual hierarchy variants for [AppButton].
enum AppButtonVariant { primary, secondary, danger, text }

/// Unified button component enforcing touch targets, loading indicators,
/// duplicate-tap prevention, and light/dark consistency.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
    this.loadingLabel,
  });

  const AppButton.primary({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
    this.loadingLabel,
  }) : variant = AppButtonVariant.primary;

  const AppButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
    this.loadingLabel,
  }) : variant = AppButtonVariant.secondary;

  const AppButton.danger({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.icon,
    this.loadingLabel,
  }) : variant = AppButtonVariant.danger;

  const AppButton.text({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.fullWidth = false,
    this.icon,
    this.loadingLabel,
  }) : variant = AppButtonVariant.text;

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool fullWidth;
  final IconData? icon;
  final String? loadingLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final effectiveOnPressed = isLoading ? null : onPressed;

    final spinnerColor = switch (variant) {
      AppButtonVariant.primary || AppButtonVariant.danger => AppColors.white,
      AppButtonVariant.secondary => palette.textPrimary,
      AppButtonVariant.text => palette.primary,
    };

    final Widget content = isLoading
        ? Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: spinnerColor,
                ),
              ),
              if (loadingLabel != null) ...[
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: Text(
                    loadingLabel!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AppSpacing.iconSm),
                const SizedBox(width: AppSpacing.sm),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );

    final Widget button = switch (variant) {
      AppButtonVariant.primary => ElevatedButton(
        onPressed: effectiveOnPressed,
        child: content,
      ),
      AppButtonVariant.secondary => OutlinedButton(
        onPressed: effectiveOnPressed,
        child: content,
      ),
      AppButtonVariant.danger => OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: palette.error,
          side: BorderSide(color: palette.error),
          backgroundColor: palette.errorSoft,
        ),
        onPressed: effectiveOnPressed,
        child: content,
      ),
      AppButtonVariant.text => TextButton(
        onPressed: effectiveOnPressed,
        child: content,
      ),
    };

    if (!fullWidth) return button;

    return SizedBox(width: double.infinity, child: button);
  }
}

/// Accessible icon button guaranteeing a minimum 44x44 touch target and tooltip.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.iconColor,
    this.backgroundColor,
    this.borderColor,
    this.iconSize = AppSpacing.iconMd,
    this.size = AppSpacing.minTouchTarget,
    this.isCircular = true,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Color? iconColor;
  final Color? backgroundColor;
  final Color? borderColor;
  final double iconSize;
  final double size;
  final bool isCircular;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final resolvedSize = size < AppSpacing.minTouchTarget
        ? AppSpacing.minTouchTarget
        : size;

    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: backgroundColor ?? Colors.transparent,
          shape: isCircular
              ? CircleBorder(
                  side: borderColor != null
                      ? BorderSide(color: borderColor!)
                      : BorderSide.none,
                )
              : RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  side: borderColor != null
                      ? BorderSide(color: borderColor!)
                      : BorderSide.none,
                ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: SizedBox(
              width: resolvedSize,
              height: resolvedSize,
              child: Center(
                child: Icon(
                  icon,
                  size: iconSize,
                  color: iconColor ?? palette.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
