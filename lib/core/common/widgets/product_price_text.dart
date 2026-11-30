import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/product_price_text_view_model.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

class ProductPriceText extends StatelessWidget {
  const ProductPriceText({super.key, required this.productPriceTextModel});

  final ProductPriceTextModel productPriceTextModel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final symbol = productPriceTextModel.currencySymbol == r'$'
        ? context.l10n.currencySymbol
        : productPriceTextModel.currencySymbol;
    final formatted = TFormatter.formatPriceString(
      productPriceTextModel.price,
      locale: context.localeCode,
      symbol: symbol,
    );

    final baseStyle = productPriceTextModel.smallSize
        ? Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: palette.textPrimary,
          )
        : Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: palette.textPrimary,
          );

    return Text(
      formatted,
      maxLines: productPriceTextModel.maxLines,
      overflow: TextOverflow.ellipsis,
      style: baseStyle?.copyWith(
        decoration: productPriceTextModel.lineThrough
            ? TextDecoration.lineThrough
            : null,
      ),
    );
  }
}
