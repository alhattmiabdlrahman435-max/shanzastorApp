import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/personalization/presentation/view_models/profile_entity_tile_model.dart';

class ProfileEntityTile extends StatelessWidget {
  const ProfileEntityTile({super.key, required this.profileEntityTileModel});

  final ProfileEntityTileModel profileEntityTileModel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final trailingIcon =
        profileEntityTileModel.trailing ??
        (context.isRtl ? Iconsax.arrow_left_2 : Iconsax.arrow_right_34);

    return InkWell(
      onTap: profileEntityTileModel.onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 50),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  profileEntityTileModel.title,
                  style: Theme.of(context).textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 5,
                child: Text(
                  profileEntityTileModel.value,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (profileEntityTileModel.onTap != null)
                Icon(
                  trailingIcon,
                  size: AppSpacing.iconSm,
                  color: palette.textSecondary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
