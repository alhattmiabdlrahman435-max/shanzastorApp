import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_shadows.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

/// Apple HIG capsule/circular add-to-cart action button with haptic feedback
/// and animated checkmark state transition.
class AddToCartContainer extends StatelessWidget {
  const AddToCartContainer({
    super.key,
    this.onPressed,
    this.isInCart = false,
  });

  final VoidCallback? onPressed;
  final bool isInCart;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final bgColor = isInCart ? palette.success : palette.primary;

    return Semantics(
      button: true,
      label: isInCart ? l10n.addedToCart : l10n.addToCartTooltip,
      child: Tooltip(
        message: isInCart ? l10n.addedToCart : l10n.addToCartTooltip,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: AppShadows.floatingButtonShadow(context),
          ),
          child: Material(
            color: bgColor,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () {
                if (onPressed != null) {
                  HapticFeedback.lightImpact();
                  onPressed!();
                }
              },
              child: SizedBox(
                width: 38,
                height: 38,
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      isInCart ? Iconsax.tick_circle : Iconsax.add,
                      key: ValueKey(isInCart),
                      size: AppSpacing.iconSm + 2,
                      color: AppColors.white,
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
