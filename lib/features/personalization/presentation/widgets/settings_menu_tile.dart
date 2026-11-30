import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/personalization/presentation/view_models/settings_menu_tile_model.dart';

class SettingsMenuTile extends StatelessWidget {
  const SettingsMenuTile({super.key, required this.settingsMenuTileModel});

  final SettingsMenuTileModel settingsMenuTileModel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      minVerticalPadding: AppSpacing.sm,
      onTap: settingsMenuTileModel.onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: palette.primarySoft,
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Icon(
          settingsMenuTileModel.leading,
          color: palette.primary,
          size: 20,
        ),
      ),
      title: Text(
        settingsMenuTileModel.title,
        style: Theme.of(
          context,
        ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        settingsMenuTileModel.subtitle,
        style: Theme.of(context).textTheme.bodySmall,
      ),
      trailing: settingsMenuTileModel.trailing ??
          Icon(
            context.isRtl
                ? CupertinoIcons.chevron_back
                : CupertinoIcons.chevron_forward,
            size: 16,
            color: palette.textTertiary,
          ),
    );
  }
}
