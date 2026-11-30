import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/brand_title_with_verification_view_model.dart';
import 'package:t_store/core/common/view_models/circular_icon_view_model.dart';
import 'package:t_store/core/common/widgets/add_to_cart_container.dart';
import 'package:t_store/core/common/widgets/brand_title_with_verification.dart';
import 'package:t_store/core/common/widgets/circular_icon.dart';
import 'package:t_store/core/common/widgets/sale_tag.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_shadows.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_cached_image.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_state.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/presentation/views/product_details_view.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_cubit.dart';

/// Premium Product Card conforming to Apple HIG standards:
/// - 28.0 pt corner radius (iOS 18 standard platter radius)
/// - Multi-layered subtle ambient depth shadows
/// - Seamless top hero image with fail-safe shimmer
/// - Floating gradient discount badge and frosted glass wishlist button
/// - Elevated typography, gold rating indicator, hairline divider, and capsule CTA
class VerticalProductCard extends StatelessWidget {
  const VerticalProductCard({
    super.key,
    required this.product,
    this.width,
    this.margin,
  });

  final ProductEntity product;
  final double? width;
  final EdgeInsetsGeometry? margin;

  bool _isGuest(BuildContext context) {
    try {
      final authState = context.read<AuthCubit>().state;
      return authState is AuthGuest || authState is AuthUnauthenticated;
    } catch (_) {
      return false;
    }
  }

  void _handleWishlistTap(BuildContext context) {
    if (_isGuest(context)) {
      THelperFunctions.showSnackBar(
        context: context,
        message: context.l10n.guestWishlistPrompt,
        type: SnackBarType.warning,
      );
      return;
    }
    try {
      context.read<WishlistCubit>().toggleWishlist(product.id);
    } catch (_) {}
  }

  void _handleAddToCart(BuildContext context) {
    HapticFeedback.lightImpact();
    if (!product.isInStock) {
      THelperFunctions.showSnackBar(
        context: context,
        message: context.l10n.outOfStock,
        type: SnackBarType.warning,
      );
      return;
    }
    try {
      context.read<CartCubit>().addToCart(productId: product.id);
      THelperFunctions.showSnackBar(
        context: context,
        message: context.l10n.addedToCart,
        type: SnackBarType.success,
      );
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final imageUrl = product.images.isNotEmpty
        ? product.images.first
        : (product.thumbnail ?? '');
    final fallbackAsset = TImages.productsImages.isNotEmpty
        ? TImages.productsImages[
            product.id.hashCode.abs() % TImages.productsImages.length]
        : null;

    bool isInWishlist = false;
    try {
      isInWishlist = context.watch<WishlistCubit>().isInWishlist(product.id);
    } catch (_) {}

    bool isInCart = false;
    try {
      final cartState = context.watch<CartCubit>().state;
      if (cartState is CartLoaded) {
        isInCart = cartState.items.any((item) => item.productId == product.id);
      }
    } catch (_) {}

    final formattedPrice = TFormatter.formatCurrency(
      product.effectivePrice,
      locale: context.localeCode,
      symbol: l10n.currencySymbol,
    );

    final semanticText = '${product.name}, ${product.rating > 0 ? "Rating: ${product.rating}, " : ""}$formattedPrice';

    return Semantics(
      label: semanticText,
      button: true,
      hint: context.localeCode == 'ar' ? 'انقر لعرض تفاصيل المنتج' : 'Tap to view product details',
      child: Container(
        width: width,
        margin: margin,
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: palette.border),
          boxShadow: AppShadows.premiumCardShadow(context),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.card),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              HapticFeedback.lightImpact();
              THelperFunctions.navigateToScreen(
                context,
                ProductDetailsView(product: product),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Top Wide Hero Image with Floating Badges
                Expanded(
                  flex: 11,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(AppRadius.card),
                        ),
                        child: Container(
                          color: palette.surfaceSecondary,
                          child: AppCachedImage(
                            imageUrl: imageUrl,
                            fallbackAsset: fallbackAsset,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                      ),

                      // Special Discount Badge
                      if (product.hasDiscount)
                        PositionedDirectional(
                          top: AppSpacing.sm + 2,
                          start: AppSpacing.sm + 2,
                          child: SaleTag(
                            discountPercentage: product.discountPercentage,
                          ),
                        ),

                      // Wishlist Floating Button
                      PositionedDirectional(
                        top: AppSpacing.sm,
                        end: AppSpacing.sm,
                        child: CircularIcon(
                          withShadow: true,
                          tooltip: isInWishlist
                              ? l10n.removeFromWishlistTooltip
                              : l10n.addToWishlistTooltip,
                          circularIconModel: CircularIconModel(
                            height: 34,
                            width: 34,
                            iconSize: 18,
                            icon: isInWishlist ? Iconsax.heart5 : Iconsax.heart,
                            color: isInWishlist ? palette.error : palette.textSecondary,
                            backgroundColor: palette.surface.withValues(alpha: 0.94),
                            onPressed: () => _handleWishlistTap(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 2. Body Details (Title, Rating, Brand, Divider, Price & Cart CTA)
                Expanded(
                  flex: 10,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.sm + 4,
                      AppSpacing.sm,
                      AppSpacing.sm + 4,
                      AppSpacing.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Title & Rating Header
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              product.name,
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13.5,
                                    height: 1.25,
                                    color: palette.textPrimary,
                                  ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),

                            // Brand & Rating row
                            Row(
                              children: [
                                if (product.brandName != null &&
                                    product.brandName!.isNotEmpty)
                                  Expanded(
                                    child: BrandTitleWithVerification(
                                      brandTitleWithVerificationModel:
                                          BrandTitleWithVerificationModel(
                                        brandName: product.brandName!,
                                      ),
                                    ),
                                  ),
                                if (product.rating > 0) ...[
                                  const Icon(
                                    Iconsax.star5,
                                    color: Color(0xFFD4AF37), // Apple/Booking Gold
                                    size: 13,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    TFormatter.formatNumber(
                                      product.rating,
                                      locale: context.localeCode,
                                    ),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11.5,
                                      color: palette.textPrimary,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),

                        // Fine hairline divider
                        Divider(
                          color: palette.border.withValues(alpha: 0.6),
                          height: 1,
                        ),

                        // Price and Action Button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    formattedPrice,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.5,
                                          color: palette.primary,
                                        ),
                                  ),
                                  if (product.hasDiscount)
                                    Text(
                                      TFormatter.formatCurrency(
                                        product.price,
                                        locale: context.localeCode,
                                        symbol: l10n.currencySymbol,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            decoration: TextDecoration.lineThrough,
                                            color: palette.textTertiary,
                                            fontSize: 10.5,
                                          ),
                                    ),
                                ],
                              ),
                            ),
                            AddToCartContainer(
                              isInCart: isInCart,
                              onPressed: () => _handleAddToCart(context),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
