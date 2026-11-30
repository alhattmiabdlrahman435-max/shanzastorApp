import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/brand_showcase_view_model.dart';
import 'package:t_store/core/common/widgets/brand_card.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/widgets/app_cached_image.dart';
import 'package:t_store/core/widgets/app_card.dart';

class BrandShowcase extends StatelessWidget {
  const BrandShowcase(this.brandShowcaseModel, {super.key});

  final BrandShowcaseModel brandShowcaseModel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final products = brandShowcaseModel.topThreeProductsOfBrand;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      margin: const EdgeInsetsDirectional.only(bottom: AppSpacing.lg),
      borderRadius: AppRadius.card,
      backgroundColor: palette.surface,
      showBorder: true,
      withShadow: true,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: BrandCard(
                  brandCardModel: brandShowcaseModel.brandCardModel.copyWith(
                    showBorder: false,
                  ),
                ),
              ),
              if (brandShowcaseModel.brandCardModel.onTap != null)
                IconButton(
                  onPressed: brandShowcaseModel.brandCardModel.onTap,
                  icon: Icon(
                    Directionality.of(context) == TextDirection.rtl
                        ? Iconsax.arrow_left_2
                        : Iconsax.arrow_right_3,
                    size: AppSpacing.iconSm,
                    color: palette.textSecondary,
                  ),
                ),
            ],
          ),
          if (products.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: List.generate(products.length, (index) {
                final product = products[index];
                final isLast = index == products.length - 1;
                return Expanded(
                  child: Container(
                    height: 88,
                    margin: EdgeInsetsDirectional.only(
                      end: isLast ? 0 : AppSpacing.sm,
                    ),
                    padding: const EdgeInsets.all(AppSpacing.xs + 2),
                    decoration: BoxDecoration(
                      color: palette.surfaceSecondary,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(
                        color: palette.border.withValues(alpha: 0.5),
                        width: 0.8,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      child: AppCachedImage(
                        imageUrl: product,
                        fallbackAsset: TImages.productsImages[
                            index % TImages.productsImages.length],
                        fit: BoxFit.contain,
                        errorIcon: Iconsax.box,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ],
      ),
    );
  }
}
