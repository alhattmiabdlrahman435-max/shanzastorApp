import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/brand_title_with_verification_view_model.dart';
import 'package:t_store/core/common/view_models/product_title_text_view_model.dart';
import 'package:t_store/core/common/view_models/rounded_image_view_model.dart';
import 'package:t_store/core/common/widgets/brand_title_with_verification.dart';
import 'package:t_store/core/common/widgets/product_title_text.dart';
import 'package:t_store/core/common/widgets/rounded_image.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/features/cart/domain/entities/cart_item_entity.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key, this.item, this.onRemove});

  final CartItemEntity? item;
  final VoidCallback? onRemove;

  String _localizedAttributeKey(BuildContext context, String key) {
    final lower = key.toLowerCase().trim();
    if (lower == 'color' || lower == 'colors') return context.l10n.colorLabel;
    if (lower == 'size' || lower == 'sizes') return context.l10n.sizeLabel;
    return key;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final product = item?.product;
    final imageUrl = product != null
        ? (product.images.isNotEmpty
              ? product.images.first
              : (product.thumbnail ?? TImages.productImage5))
        : TImages.productImage5;
    final brandName = product?.brandName ?? product?.categoryName ?? '';
    final attributes = item?.selectedAttributes;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RoundedImage(
          roundedImageModel: RoundedImageModel(
            image: imageUrl,
            isNetworkImage: imageUrl.startsWith('http'),
            applyImageRadius: true,
            borderRadius: AppRadius.md,
            width: 64,
            height: 64,
            fit: BoxFit.cover,
            padding: const EdgeInsets.all(AppSpacing.xs),
            backgroundColor: palette.surfaceSecondary,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (brandName.trim().isNotEmpty) ...[
                BrandTitleWithVerification(
                  brandTitleWithVerificationModel:
                      BrandTitleWithVerificationModel(brandName: brandName),
                ),
                const SizedBox(height: 2),
              ],
              ProductTitleText(
                productTitleTextModel: ProductTitleTextModel(
                  title: product?.name ?? l10n.productDetails,
                  maxLines: 2,
                  smallSize: true,
                ),
              ),
              if (attributes != null && attributes.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xs),
                Text.rich(
                  TextSpan(
                    children: attributes.entries
                        .expand(
                          (entry) => [
                            TextSpan(
                              text:
                                  '${_localizedAttributeKey(context, entry.key)}: ',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            TextSpan(
                              text: '${entry.value}  ',
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ],
                        )
                        .toList(),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (onRemove != null)
          AppIconButton(
            icon: Iconsax.trash,
            tooltip: l10n.removeFromCartTooltip,
            iconColor: palette.error,
            iconSize: 18,
            onPressed: onRemove,
          ),
      ],
    );
  }
}
