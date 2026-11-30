import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/circular_icon_view_model.dart';
import 'package:t_store/core/common/widgets/circular_icon.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

class ProductQuantityWithAddAndRemoveButtons extends StatelessWidget {
  const ProductQuantityWithAddAndRemoveButtons({
    super.key,
    this.quantity = 1,
    this.onIncrement,
    this.onDecrement,
  });

  final int quantity;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularIcon(
          tooltip: l10n.decreaseQuantityTooltip,
          circularIconModel: CircularIconModel(
            icon: Iconsax.minus,
            width: 34,
            height: 34,
            iconSize: 16,
            color: palette.textPrimary,
            backgroundColor: palette.surfaceMuted,
            onPressed: onDecrement,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: Text(
            TFormatter.formatNumber(quantity, locale: context.localeCode),
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        CircularIcon(
          tooltip: l10n.increaseQuantityTooltip,
          circularIconModel: CircularIconModel(
            icon: Iconsax.add,
            width: 34,
            height: 34,
            iconSize: 16,
            color: AppColors.white,
            backgroundColor: palette.primary,
            onPressed: onIncrement,
          ),
        ),
      ],
    );
  }
}
