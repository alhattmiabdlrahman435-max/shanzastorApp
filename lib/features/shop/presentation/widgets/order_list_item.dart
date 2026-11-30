import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/core/widgets/app_confirmation_dialog.dart';
import 'package:t_store/core/widgets/app_status_badge.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/orders/domain/entities/order_entity.dart';
import 'package:t_store/features/shop/presentation/views/cart_view.dart';

class OrderListItem extends StatelessWidget {
  const OrderListItem({super.key, this.order, this.onCancelOrder});

  final OrderEntity? order;
  final VoidCallback? onCancelOrder;

  String _localizedStatus(BuildContext context, OrderStatus status) {
    final l10n = context.l10n;
    switch (status) {
      case OrderStatus.pending:
        return l10n.statusPending;
      case OrderStatus.confirmed:
        return l10n.statusConfirmed;
      case OrderStatus.processing:
        return l10n.statusProcessing;
      case OrderStatus.shipped:
        return l10n.statusShipped;
      case OrderStatus.delivered:
        return l10n.statusDelivered;
      case OrderStatus.cancelled:
        return l10n.statusCancelled;
      case OrderStatus.refunded:
        return l10n.statusRefunded;
    }
  }

  (AppBadgeTone tone, IconData icon) _statusStyle(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return (AppBadgeTone.warning, Iconsax.clock);
      case OrderStatus.confirmed:
        return (AppBadgeTone.info, Iconsax.tick_circle);
      case OrderStatus.processing:
        return (AppBadgeTone.primary, Iconsax.box_time);
      case OrderStatus.shipped:
        return (AppBadgeTone.primary, Iconsax.truck_fast);
      case OrderStatus.delivered:
        return (AppBadgeTone.success, Iconsax.verify5);
      case OrderStatus.cancelled:
        return (AppBadgeTone.error, Iconsax.close_circle);
      case OrderStatus.refunded:
        return (AppBadgeTone.neutral, Iconsax.rotate_left);
    }
  }

  Future<void> _confirmAndCancel(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await AppConfirmationDialog.show(
      context: context,
      title: l10n.cancelOrderConfirmTitle,
      message: l10n.cancelOrderConfirmMessage,
      confirmLabel: l10n.cancelOrder,
      isDestructive: true,
      icon: Iconsax.close_circle,
    );
    if (confirmed) {
      onCancelOrder?.call();
    }
  }

  void _reorder(BuildContext context, OrderEntity currentOrder) {
    try {
      final cartCubit = context.read<CartCubit>();
      for (final item in currentOrder.items) {
        cartCubit.addToCart(
          productId: item.productId,
          quantity: item.quantity,
          selectedAttributes: item.selectedAttributes,
        );
      }
      THelperFunctions.showSnackBar(
        context: context,
        message: 'تمت إضافة عناصر الطلب إلى سلة التسوق',
        type: SnackBarType.success,
      );
      THelperFunctions.navigateToScreen(context, const CartView());
    } catch (_) {}
  }

  static void _copyOrderNumber(BuildContext context, String orderNumber) {
    Clipboard.setData(ClipboardData(text: orderNumber));
    THelperFunctions.showSnackBar(
      context: context,
      message: context.l10n.orderNumberCopied,
      type: SnackBarType.success,
    );
  }

  Widget _buildStatusTimeline(BuildContext context, OrderStatus currentStatus) {
    if (currentStatus == OrderStatus.cancelled ||
        currentStatus == OrderStatus.refunded) {
      return const SizedBox.shrink();
    }

    final palette = context.palette;
    final steps = [
      (OrderStatus.pending, 'قيد المراجعة', Iconsax.clock),
      (OrderStatus.confirmed, 'تم التأكيد', Iconsax.tick_circle),
      (OrderStatus.processing, 'قيد التجهيز', Iconsax.box),
      (OrderStatus.shipped, 'خرج للتوصيل', Iconsax.truck_fast),
      (OrderStatus.delivered, 'تم التسليم', Iconsax.verify),
    ];

    int currentStepIndex = 0;
    switch (currentStatus) {
      case OrderStatus.pending:
        currentStepIndex = 0;
        break;
      case OrderStatus.confirmed:
        currentStepIndex = 1;
        break;
      case OrderStatus.processing:
        currentStepIndex = 2;
        break;
      case OrderStatus.shipped:
        currentStepIndex = 3;
        break;
      case OrderStatus.delivered:
        currentStepIndex = 4;
        break;
      default:
        currentStepIndex = 0;
    }

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: palette.surfaceSecondary,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'متابعة حالة الطلب',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: List.generate(steps.length * 2 - 1, (index) {
              if (index.isOdd) {
                final lineStepIndex = index ~/ 2;
                final isPassed = lineStepIndex < currentStepIndex;
                return Expanded(
                  child: Container(
                    height: 2.5,
                    color: isPassed
                        ? palette.primary
                        : palette.borderStrong,
                  ),
                );
              }

              final stepIndex = index ~/ 2;
              final isPassed = stepIndex <= currentStepIndex;
              final isCurrent = stepIndex == currentStepIndex;

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: isCurrent ? 28 : 22,
                    height: isCurrent ? 28 : 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isPassed ? palette.primary : palette.surface,
                      border: Border.all(
                        color: isPassed
                            ? palette.primary
                            : palette.borderStrong,
                        width: 1.5,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        steps[stepIndex].$3,
                        size: isCurrent ? 14 : 11,
                        color: isPassed ? AppColors.white : palette.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: 52,
                    child: Text(
                      steps[stepIndex].$2,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: TextStyle(
                        fontSize: 8.5,
                        fontWeight: isCurrent
                            ? FontWeight.w700
                            : (isPassed ? FontWeight.w600 : FontWeight.w400),
                        color: isCurrent
                            ? palette.primary
                            : (isPassed
                                ? palette.textPrimary
                                : palette.textSecondary),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  void _showOrderDetails(BuildContext context) {
    final currentOrder = order;
    if (currentOrder == null) return;

    final l10n = context.l10n;
    final palette = context.palette;
    final locale = context.localeCode;
    final canCancel =
        currentOrder.status == OrderStatus.pending ||
        currentOrder.status == OrderStatus.confirmed;
    final (tone, icon) = _statusStyle(currentOrder.status);
    final shortId = currentOrder.displayOrderNumber;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.pagePadding(context),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      onTap: () => _copyOrderNumber(context, '#$shortId'),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 2,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                '${l10n.orderNumberLabel}: #$shortId',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Tooltip(
                              message: l10n.copyOrderNumber,
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: palette.primary.withValues(alpha: 0.1),
                                  borderRadius:
                                      BorderRadius.circular(AppRadius.sm),
                                ),
                                child: Icon(
                                  Iconsax.copy,
                                  size: 16,
                                  color: palette.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  AppStatusBadge(
                    label: _localizedStatus(context, currentOrder.status),
                    tone: tone,
                    icon: icon,
                  ),
                ],
              ),
              const Divider(height: AppSpacing.sectionGap),

              // Order Status Tracking Progress
              _buildStatusTimeline(context, currentOrder.status),
              const SizedBox(height: AppSpacing.md),

              ...currentOrder.items.map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.xs,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${item.productName} × ${TFormatter.formatNumber(item.quantity, locale: locale)}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        TFormatter.formatCurrency(
                          item.totalPrice,
                          locale: locale,
                          symbol: l10n.currencySymbol,
                        ),
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: AppSpacing.sectionGap),
              if (currentOrder.shippingAddress != null ||
                  currentOrder.trackingNumber != null ||
                  currentOrder.assignedDriverName != null ||
                  currentOrder.paymentReference != null) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  decoration: BoxDecoration(
                    color: palette.surfaceSecondary,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(color: palette.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (currentOrder.shippingAddress != null)
                        Text(
                          '${l10n.shippingAddress}: ${currentOrder.shippingAddress!.fullAddress}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      if (currentOrder.trackingNumber != null &&
                          currentOrder.trackingNumber!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          'رقم التتبع: ${currentOrder.trackingNumber}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                      if (currentOrder.assignedDriverName != null &&
                          currentOrder.assignedDriverName!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          'المندوب: ${currentOrder.assignedDriverName}'
                          '${currentOrder.assignedDriverPhone != null ? " (${currentOrder.assignedDriverPhone})" : ""}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                      if (currentOrder.paymentReference != null &&
                          currentOrder.paymentReference!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          'مرجع الدفع: ${currentOrder.paymentReference}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.orderTotal,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  Text(
                    TFormatter.formatCurrency(
                      currentOrder.total,
                      locale: locale,
                      symbol: l10n.currencySymbol,
                    ),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: palette.primary,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: AppButton.secondary(
                      label: l10n.reorder,
                      icon: Iconsax.rotate_right,
                      onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _reorder(context, currentOrder);
                      },
                    ),
                  ),
                  if (canCancel && onCancelOrder != null) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: AppButton.danger(
                        label: l10n.cancelOrder,
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                          _confirmAndCancel(context);
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final locale = context.localeCode;

    final shortId = order != null ? order!.displayOrderNumber : '--------';

    final status = order?.status ?? OrderStatus.pending;
    final (tone, statusIcon) = _statusStyle(status);

    final totalFormatted = order != null
        ? TFormatter.formatCurrency(
            order!.total,
            locale: locale,
            symbol: l10n.currencySymbol,
          )
        : TFormatter.formatCurrency(0, locale: locale, symbol: l10n.currencySymbol);

    final formattedDate = order?.createdAt != null
        ? TFormatter.formatDate(order!.createdAt!, locale: locale)
        : '--/--/----';

    return AppCard(
      onTap: order != null ? () => _showOrderDetails(context) : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppStatusBadge(
                      label: _localizedStatus(context, status),
                      tone: tone,
                      icon: statusIcon,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      totalFormatted,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                context.isRtl ? Iconsax.arrow_left_2 : Iconsax.arrow_right_34,
                size: AppSpacing.iconSm,
                color: palette.textSecondary,
              ),
            ],
          ),
          const Divider(height: AppSpacing.sectionGap),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Iconsax.tag,
                      size: AppSpacing.iconSm,
                      color: palette.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.orderNumberLabel,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  '#$shortId',
                                  style: Theme.of(context).textTheme.titleSmall,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (order != null) ...[
                                const SizedBox(width: 4),
                                Tooltip(
                                  message: l10n.copyOrderNumber,
                                  child: InkWell(
                                    borderRadius:
                                        BorderRadius.circular(AppRadius.xs),
                                    onTap: () =>
                                        _copyOrderNumber(context, '#$shortId'),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2),
                                      child: Icon(
                                        Iconsax.copy,
                                        size: 13,
                                        color: palette.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Iconsax.calendar,
                      size: AppSpacing.iconSm,
                      color: palette.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.shippingDateLabel,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          Text(
                            formattedDate,
                            style: Theme.of(context).textTheme.titleSmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: palette.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: order != null ? () => _reorder(context, order!) : null,
                icon: const Icon(Iconsax.rotate_right, size: 14),
                label: Text(
                  l10n.reorder,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
