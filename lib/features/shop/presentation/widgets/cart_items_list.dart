import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/common/view_models/product_price_text_view_model.dart';
import 'package:t_store/core/common/widgets/product_price_text.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/features/cart/domain/entities/cart_item_entity.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/shop/presentation/widgets/cart_item.dart';
import 'package:t_store/features/shop/presentation/widgets/product_quantity_with_add_and_remove_buttons.dart';

class CartItemsList extends StatelessWidget {
  const CartItemsList({
    super.key,
    this.items = const [],
    this.showAddRemoveButtons = true,
    this.shrinkWrap = false,
  });

  final List<CartItemEntity> items;
  final bool showAddRemoveButtons;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap
          ? const NeverScrollableScrollPhysics()
          : const AlwaysScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        final item = items[index];
        return AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            children: [
              CartItem(
                item: item,
                onRemove: showAddRemoveButtons
                    ? () => context.read<CartCubit>().removeFromCart(item.id)
                    : null,
              ),
              const SizedBox(height: AppSpacing.md),
              const Divider(),
              const SizedBox(height: AppSpacing.sm),
              if (showAddRemoveButtons)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ProductQuantityWithAddAndRemoveButtons(
                      quantity: item.quantity,
                      onDecrement: () =>
                          context.read<CartCubit>().decrementQuantity(item.id),
                      onIncrement: () =>
                          context.read<CartCubit>().incrementQuantity(item.id),
                    ),
                    ProductPriceText(
                      productPriceTextModel: ProductPriceTextModel(
                        price: item.totalPrice.toString(),
                        smallSize: true,
                      ),
                    ),
                  ],
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '× ${TFormatter.formatNumber(item.quantity, locale: context.localeCode)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    ProductPriceText(
                      productPriceTextModel: ProductPriceTextModel(
                        price: item.totalPrice.toString(),
                        smallSize: true,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}
