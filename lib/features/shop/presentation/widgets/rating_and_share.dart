import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';

class RatingAndShare extends StatelessWidget {
  const RatingAndShare({super.key, this.product});

  final ProductEntity? product;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final locale = context.localeCode;
    final rating = product?.rating ?? 0.0;
    final reviewsCount = product?.reviewsCount ?? 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(Iconsax.star5, color: palette.warning, size: 20),
            const SizedBox(width: AppSpacing.sm),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${TFormatter.formatNumber(rating, locale: locale)} ',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text:
                        '(${TFormatter.formatNumber(reviewsCount, locale: locale)})',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
        AppIconButton(
          icon: Icons.share_outlined,
          tooltip: l10n.shareProductTooltip,
          iconColor: palette.textSecondary,
          onPressed: () {
            final name = product?.name ?? l10n.productDetails;
            final price = product != null
                ? TFormatter.formatCurrency(
                    product!.effectivePrice,
                    locale: locale,
                    symbol: l10n.currencySymbol,
                  )
                : '';
            final shareText = price.isNotEmpty ? '$name - $price' : name;
            Clipboard.setData(ClipboardData(text: shareText));
            THelperFunctions.showSnackBar(
              context: context,
              message: l10n.shareProductMessage,
              type: SnackBarType.success,
            );
          },
        ),
      ],
    );
  }
}
