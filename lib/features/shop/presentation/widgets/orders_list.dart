import 'package:flutter/material.dart';
import 'package:t_store/core/utils/constants/sizes.dart';
import 'package:t_store/features/orders/domain/entities/order_entity.dart';
import 'package:t_store/features/shop/presentation/widgets/order_list_item.dart';

class OrdersList extends StatelessWidget {
  const OrdersList({super.key, this.orders = const [], this.onCancelOrder});

  final List<OrderEntity> orders;
  final ValueChanged<String>? onCancelOrder;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: orders.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: TSizes.spaceBtwItems),
      itemBuilder: (context, index) {
        final order = orders[index];
        return OrderListItem(
          order: order,
          onCancelOrder: onCancelOrder != null
              ? () => onCancelOrder!(order.id)
              : null,
        );
      },
    );
  }
}
