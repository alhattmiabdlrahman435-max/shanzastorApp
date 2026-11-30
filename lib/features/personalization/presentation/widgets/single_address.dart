import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/features/personalization/presentation/view_models/single_address_model.dart';

class SingleAddress extends StatelessWidget {
  const SingleAddress({super.key, required this.singleAddressModel});

  final SingleAddressModel singleAddressModel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    return AppCard(
      onTap: singleAddressModel.onTap,
      backgroundColor: singleAddressModel.isSelected
          ? palette.primarySoft
          : palette.surface,
      borderColor: singleAddressModel.isSelected
          ? palette.primary
          : palette.border,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  singleAddressModel.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  singleAddressModel.phoneNumber,
                  textDirection: TextDirection.ltr,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: palette.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  singleAddressModel.address,
                  softWrap: true,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (singleAddressModel.isSelected)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  child: Icon(
                    Iconsax.tick_circle5,
                    color: palette.primary,
                    size: 22,
                  ),
                ),
              if (singleAddressModel.onDelete != null)
                AppIconButton(
                  icon: Iconsax.trash,
                  tooltip: l10n.deleteAddressConfirmTitle,
                  iconColor: palette.error,
                  iconSize: 20,
                  onPressed: singleAddressModel.onDelete,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
