import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';

/// Ultra-modern luxury sticky bottom action bar with seamless background matching the screen.
class BottomAddToCart extends StatelessWidget {
  const BottomAddToCart({
    super.key,
    this.quantity = 1,
    this.inStock = true,
    this.isLoading = false,
    this.onIncrement,
    this.onDecrement,
    this.onAddToCart,
  });

  final int quantity;
  final bool inStock;
  final bool isLoading;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  final VoidCallback? onAddToCart;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final horizontal = AppSpacing.horizontalFor(context);

    return Container(
      color: palette.background,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontal,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              // 1. Sleek Stepper Capsule
              Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: palette.surfaceSecondary,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: palette.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Decrement Button
                    _buildStepperButton(
                      context: context,
                      icon: Iconsax.minus,
                      isEnabled: quantity > 1,
                      tooltip: l10n.decreaseQuantityTooltip,
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        onDecrement?.call();
                      },
                    ),

                    // Quantity Number
                    Container(
                      constraints: const BoxConstraints(minWidth: 32),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xs,
                      ),
                      child: Text(
                        TFormatter.formatNumber(
                          quantity,
                          locale: context.localeCode,
                        ),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: palette.textPrimary,
                        ),
                      ),
                    ),

                    // Increment Button
                    _buildStepperButton(
                      context: context,
                      icon: Iconsax.add,
                      isEnabled: inStock,
                      tooltip: l10n.increaseQuantityTooltip,
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        onIncrement?.call();
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              // 2. Prominent Add To Cart CTA
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: AppButton.primary(
                    label: inStock ? l10n.addToCart : l10n.outOfStock,
                    isLoading: isLoading,
                    onPressed: inStock ? (onAddToCart ?? () {}) : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepperButton({
    required BuildContext context,
    required IconData icon,
    required bool isEnabled,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    final palette = context.palette;

    return SizedBox(
      width: 38,
      height: 38,
      child: IconButton(
        tooltip: tooltip,
        padding: EdgeInsets.zero,
        splashRadius: 18,
        icon: Icon(
          icon,
          size: 16,
          color: isEnabled ? palette.textPrimary : palette.disabledFg,
        ),
        onPressed: isEnabled ? onPressed : null,
      ),
    );
  }
}
