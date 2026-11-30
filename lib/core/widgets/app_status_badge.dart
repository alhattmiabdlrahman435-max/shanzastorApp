import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';

/// Semantic tones for [AppStatusBadge].
enum AppBadgeTone { primary, success, warning, error, info, neutral }

/// Semantic status pill combining soft background tint, high-contrast label,
/// and optional leading icon so state is never conveyed by color alone.
class AppStatusBadge extends StatelessWidget {
  const AppStatusBadge({
    super.key,
    required this.label,
    this.tone = AppBadgeTone.neutral,
    this.icon,
    this.compact = false,
  });

  final String label;
  final AppBadgeTone tone;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    final (Color bg, Color fg) = switch (tone) {
      AppBadgeTone.primary => (palette.primarySoft, palette.primary),
      AppBadgeTone.success => (palette.successSoft, palette.success),
      AppBadgeTone.warning => (palette.warningSoft, palette.warning),
      AppBadgeTone.error => (palette.errorSoft, palette.error),
      AppBadgeTone.info => (palette.infoSoft, palette.info),
      AppBadgeTone.neutral => (palette.surfaceMuted, palette.textSecondary),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? AppSpacing.sm : AppSpacing.md,
        vertical: compact ? AppSpacing.xs : 6,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.badge),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: compact ? 12 : 14, color: fg),
            const SizedBox(width: AppSpacing.xs),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
