import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

class BillingAmountSection extends StatelessWidget {
  const BillingAmountSection({
    super.key,
    this.subtotal = 0,
    this.shippingFee = 0,
    this.discount = 0,
  });

  final double subtotal;
  final double shippingFee;
  final double discount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final locale = context.localeCode;
    final orderTotal = (subtotal + shippingFee - discount).clamp(
      0.0,
      double.infinity,
    );

    return Column(
      children: [
        _AmountRow(
          label: l10n.subtotal,
          value: TFormatter.formatCurrency(
            subtotal,
            locale: locale,
            symbol: l10n.currencySymbol,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _AmountRow(
          label: l10n.shippingFee,
          value: TFormatter.formatCurrency(
            shippingFee,
            locale: locale,
            symbol: l10n.currencySymbol,
          ),
        ),
        if (discount > 0) ...[
          const SizedBox(height: AppSpacing.sm),
          _AmountRow(
            label: l10n.discountLabel,
            value:
                '- ${TFormatter.formatCurrency(discount, locale: locale, symbol: l10n.currencySymbol)}',
            valueColor: palette.success,
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                l10n.orderTotal,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Flexible(
              child: Text(
                TFormatter.formatCurrency(
                  orderTotal,
                  locale: locale,
                  symbol: l10n.currencySymbol,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: palette.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: palette.textSecondary),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: valueColor ?? palette.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
