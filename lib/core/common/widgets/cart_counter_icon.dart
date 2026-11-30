import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/cart_counter_icon_view_model.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_typography.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';

class CartCounterIcon extends StatelessWidget {
  const CartCounterIcon({super.key, required this.cartCounterIconModel});

  final CartCounterIconModel cartCounterIconModel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    int count = cartCounterIconModel.count ?? 0;

    try {
      final cartCount = context.watch<CartCubit>().itemCount;
      if (cartCount > 0 || (cartCounterIconModel.count ?? 0) == 0) {
        count = cartCount;
      }
    } catch (_) {
      // Fallback to explicit model count if CartCubit is not in the widget tree.
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          tooltip: l10n.openCartTooltip,
          onPressed: cartCounterIconModel.onPressed,
          icon: Icon(
            Iconsax.shopping_bag,
            color: cartCounterIconModel.color ?? palette.textPrimary,
          ),
        ),
        if (count > 0)
          PositionedDirectional(
            top: 4,
            end: 4,
            child: IgnorePointer(
              child: Container(
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                padding: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: palette.error,
                  shape: count < 10 ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: count < 10 ? null : BorderRadius.circular(10),
                  border: Border.all(color: AppColors.white, width: 1.5),
                ),
                child: Center(
                  child: Text(
                    TFormatter.formatNumber(count, locale: context.localeCode),
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontFamilyFallback: AppTypography.fontFallback,
                      color: AppColors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
