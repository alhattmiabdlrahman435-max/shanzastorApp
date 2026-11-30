import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/core/widgets/app_status_badge.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/presentation/views/product_reviews_view.dart';

/// Ultra-modern luxury product header with brand badge, social proof rating,
/// Apple HIG pricing card, live stock indicator, and luxury trust guarantees.
class ProductMetadata extends StatelessWidget {
  const ProductMetadata({super.key, this.product});

  final ProductEntity? product;

  (String label, AppBadgeTone tone, IconData icon) _stockBadgeData(
    BuildContext context,
  ) {
    final l10n = context.l10n;
    final stock = product?.stock ?? 0;
    if (stock <= 0) {
      return (l10n.outOfStock, AppBadgeTone.error, Iconsax.close_circle);
    }
    if (stock <= 5) {
      return (l10n.lowStock, AppBadgeTone.warning, Iconsax.warning_2);
    }
    return (l10n.inStock, AppBadgeTone.success, Iconsax.tick_circle);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final locale = context.localeCode;
    final isDark = palette.isDark;

    final title = product?.name ?? l10n.productDetails;
    final brandName = product?.brandName ?? product?.categoryName ?? '';
    final rating = product?.rating ?? 4.8;
    final reviewsCount = product?.reviewsCount ?? 0;
    final hasDiscount = product?.hasDiscount ?? false;
    final discountPercentage = product?.discountPercentage ?? 0;
    final originalPrice = product?.price ?? 0;
    final effectivePrice = product?.effectivePrice ?? 0;
    final (stockLabel, stockTone, stockIcon) = _stockBadgeData(context);
    final savings = (originalPrice - effectivePrice).clamp(0, double.infinity);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Brand Chip & Rating Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Brand Pill
            if (brandName.trim().isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: palette.primary.withValues(alpha: isDark ? 0.15 : 0.08),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(
                    color: palette.primary.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Iconsax.verify5,
                      size: 14,
                      color: palette.primary,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      brandName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: palette.primary,
                      ),
                    ),
                  ],
                ),
              )
            else
              const SizedBox.shrink(),

            // Rating Pill (Direct link to Reviews)
            InkWell(
              onTap: () {
                HapticFeedback.lightImpact();
                THelperFunctions.navigateToScreen(
                  context,
                  ProductReviewsView(product: product),
                );
              },
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: palette.surfaceSecondary,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: palette.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Iconsax.star5,
                      size: 14,
                      color: palette.warning,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      TFormatter.formatNumber(rating, locale: locale),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: palette.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 3),
                    Text(
                      '(${TFormatter.formatNumber(reviewsCount, locale: locale)})',
                      style: TextStyle(
                        fontSize: 11,
                        color: palette.textTertiary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.md),

        // 2. Product Title
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w900,
            height: 1.35,
            letterSpacing: -0.3,
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // 3. Luxury Price & Stock Showcase Card
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          backgroundColor: isDark
              ? palette.surfaceSecondary.withValues(alpha: 0.8)
              : const Color(0xFFF9FAFB),
          borderColor: palette.border,
          borderRadius: AppRadius.card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Price and Discount Row
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  // Effective Price
                  Text(
                    TFormatter.formatCurrency(
                      effectivePrice,
                      locale: locale,
                      symbol: l10n.currencySymbol,
                    ),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: isDark ? const Color(0xFFE5C07B) : const Color(0xFFB8860B),
                      letterSpacing: -0.5,
                    ),
                  ),

                  // Strikethrough Original Price
                  if (hasDiscount && discountPercentage > 0) ...[
                    Text(
                      TFormatter.formatCurrency(
                        originalPrice,
                        locale: locale,
                        symbol: l10n.currencySymbol,
                      ),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        decoration: TextDecoration.lineThrough,
                        color: palette.textTertiary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    // Luxury Glowing Discount Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF416C), Color(0xFFFF4B2B)],
                        ),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFF4B2B).withValues(alpha: 0.35),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Iconsax.discount_shape5,
                            size: 13,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${TFormatter.formatNumber(discountPercentage, locale: locale)}% خصم',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),

              if (hasDiscount && savings > 0) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'وفرت ${TFormatter.formatCurrency(savings.toDouble(), locale: locale, symbol: l10n.currencySymbol)} عند الشراء اليوم',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: palette.success,
                  ),
                ),
              ],

              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                child: Divider(height: 1),
              ),

              // Stock Status Row
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  Text(
                    l10n.statusLabel,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: palette.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  AppStatusBadge(
                    label: stockLabel,
                    tone: stockTone,
                    icon: stockIcon,
                  ),
                  if (product != null && product!.stock > 0 && product!.stock <= 5)
                    Text(
                      'باقي ${product!.stock} قطع فقط!',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: palette.warning,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        // 4. Luxury Trust & Guarantees Badges (Inspired by Booking app Otella Badges)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildTrustPill(
                context: context,
                icon: Iconsax.truck_fast,
                label: 'شحن سريع لكافة المحافظات',
                color: const Color(0xFF0284C7),
              ),
              const SizedBox(width: AppSpacing.sm),
              _buildTrustPill(
                context: context,
                icon: Iconsax.shield_tick,
                label: 'منتج أصلي 100% مضمون',
                color: const Color(0xFF10B981),
              ),
              const SizedBox(width: AppSpacing.sm),
              _buildTrustPill(
                context: context,
                icon: Iconsax.wallet_money,
                label: 'دفع عند الاستلام أو إلكترونياً',
                color: const Color(0xFFF59E0B),
              ),
              const SizedBox(width: AppSpacing.sm),
              _buildTrustPill(
                context: context,
                icon: Iconsax.refresh_2,
                label: 'إرجاع واستبدال مرن',
                color: const Color(0xFF8B5CF6),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTrustPill({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color color,
  }) {
    final palette = context.palette;
    final isDark = palette.isDark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.12 : 0.06),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: color.withValues(alpha: isDark ? 0.25 : 0.15),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isDark ? color.withValues(alpha: 0.9) : color,
            ),
          ),
        ],
      ),
    );
  }
}
