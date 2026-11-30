import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/read_more.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/presentation/views/product_reviews_view.dart';

/// Ultra-modern luxury description and reviews preview section.
class ProductDescriptionAndReviewsSection extends StatelessWidget {
  const ProductDescriptionAndReviewsSection({super.key, this.product});

  final ProductEntity? product;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final locale = context.localeCode;
    final isDark = palette.isDark;

    final descriptionText =
        (product?.description != null &&
            product!.description!.trim().isNotEmpty)
        ? product!.description!.trim()
        : l10n.noDescriptionAvailable;
    final reviewsCount = product?.reviewsCount ?? 0;
    final rating = product?.rating ?? 4.8;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Description Header & Content
        SectionHeading(
          sectionHeadingModel: SectionHeadingModel(
            title: l10n.description,
            showActionButton: false,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          backgroundColor: isDark
              ? palette.surfaceSecondary.withValues(alpha: 0.6)
              : const Color(0xFFF9FAFB),
          borderRadius: AppRadius.card,
          child: ReadMore(text: descriptionText),
        ),

        const SizedBox(height: AppSpacing.xl),

        // 2. Reviews Summary Card
        InkWell(
          borderRadius: BorderRadius.circular(AppRadius.card),
          onTap: () {
            HapticFeedback.lightImpact();
            THelperFunctions.navigateToScreen(
              context,
              ProductReviewsView(product: product),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: isDark
                  ? palette.surfaceSecondary.withValues(alpha: 0.6)
                  : const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(color: palette.border),
            ),
            child: Row(
              children: [
                // Star Icon with Rating Score
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: palette.warning.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Icon(
                    Iconsax.star5,
                    color: palette.warning,
                    size: 22,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),

                // Reviews Title with Count
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.reviewsWithCount(reviewsCount),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 4,
                        runSpacing: 2,
                        children: [
                          Text(
                            '${TFormatter.formatNumber(rating, locale: locale)} من 5 نجوم',
                            style: TextStyle(
                              fontSize: 12,
                              color: palette.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(5, (i) {
                              return Icon(
                                i < rating.round()
                                    ? Icons.star_rounded
                                    : Icons.star_outline_rounded,
                                size: 13,
                                color: palette.warning,
                              );
                            }),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Arrow
                Icon(
                  context.isRtl
                      ? Iconsax.arrow_left_2
                      : Iconsax.arrow_right_3,
                  size: AppSpacing.iconSm,
                  color: palette.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
