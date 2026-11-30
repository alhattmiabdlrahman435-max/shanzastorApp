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

/// Horizontal Product Card conforming to Apple HIG standards:
/// - 28.0 pt corner radius
/// - Multi-layered subtle ambient depth shadows
/// - Seamless start hero image with fail-safe shimmer
/// - Floating gradient discount badge and frosted glass wishlist button
/// - Elevated typography, gold rating indicator, hairline divider, and capsule CTA
class HorizontalProductCard extends StatelessWidget {
  const HorizontalProductCard({
    super.key,
    this.product,
    this.width = 310,
    this.margin,
  });

  final ProductEntity? product;
  final double width;
  final EdgeInsetsGeometry? margin;

  bool _isGuest(BuildContext context) {
    try {
      final authState = context.read<AuthCubit>().state;
      return authState is AuthGuest || authState is AuthUnauthenticated;
    } catch (_) {
      return false;
    }
  }

  void _handleWishlistTap(BuildContext context, ProductEntity current) {
    if (_isGuest(context)) {
      THelperFunctions.showSnackBar(
        context: context,
        message: context.l10n.guestWishlistPrompt,
        type: SnackBarType.warning,
      );
      return;
    }
    try {
      context.read<WishlistCubit>().toggleWishlist(current.id);
    } catch (_) {}
  }

  void _handleAddToCart(BuildContext context, ProductEntity current) {
    HapticFeedback.lightImpact();
    if (_isGuest(context)) {
      THelperFunctions.showSnackBar(
        context: context,
        message: context.l10n.guestCartPrompt,
        type: SnackBarType.warning,
      );
      return;
    }
    try {
      context.read<CartCubit>().addToCart(productId: current.id);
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
    final current = product;
    final image = current != null
        ? (current.images.isNotEmpty
            ? current.images.first
            : (current.thumbnail ?? TImages.productImage11))
        : TImages.productImage11;

    bool isInWishlist = false;
    if (current != null) {
      try {
        isInWishlist = context.watch<WishlistCubit>().isInWishlist(current.id);
      } catch (_) {}
    }

    bool isInCart = false;
    if (current != null) {
      try {
        final cartState = context.watch<CartCubit>().state;
        if (cartState is CartLoaded) {
          isInCart = cartState.items.any((i) => i.productId == current.id);
        }
      } catch (_) {}
    }

    final effectivePrice = current?.effectivePrice ?? 0.0;
    final formattedPrice = TFormatter.formatCurrency(
      effectivePrice,
      locale: context.localeCode,
      symbol: l10n.currencySymbol,
    );

    return Container(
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
            if (current != null) {
              HapticFeedback.lightImpact();
              THelperFunctions.navigateToScreen(
                context,
                ProductDetailsView(product: current),
              );
            }
          },
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Leading Image Section
              SizedBox(
                width: 120,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadiusDirectional.horizontal(
                        start: Radius.circular(AppRadius.card),
                      ),
                      child: Container(
                        color: palette.surfaceSecondary,
                        child: AppCachedImage(
                          imageUrl: image,
                          fallbackAsset: TImages.productImage11,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                    ),
                    if (current != null && current.hasDiscount)
                      PositionedDirectional(
                        top: AppSpacing.sm,
                        start: AppSpacing.sm,
                        child: SaleTag(
                          compact: true,
                          discountPercentage: current.discountPercentage,
                        ),
                      ),
                    if (current != null)
                      PositionedDirectional(
                        top: AppSpacing.sm,
                        end: AppSpacing.sm,
                        child: CircularIcon(
                          withShadow: true,
                          tooltip: isInWishlist
                              ? l10n.removeFromWishlistTooltip
                              : l10n.addToWishlistTooltip,
                          circularIconModel: CircularIconModel(
                            width: 30,
                            height: 30,
                            iconSize: 15,
                            icon: isInWishlist ? Iconsax.heart5 : Iconsax.heart,
                            color: isInWishlist ? palette.error : palette.textSecondary,
                            backgroundColor: palette.surface.withValues(alpha: 0.94),
                            onPressed: () => _handleWishlistTap(context, current),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // 2. Trailing Details Section
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm + 2,
                    vertical: AppSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            current?.name ?? l10n.productDetails,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12.5,
                                  height: 1.2,
                                  color: palette.textPrimary,
                                ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              if (current?.brandName != null &&
                                  current!.brandName!.isNotEmpty)
                                Expanded(
                                  child: BrandTitleWithVerification(
                                    brandTitleWithVerificationModel:
                                        BrandTitleWithVerificationModel(
                                      brandName: current.brandName!,
                                    ),
                                  ),
                                ),
                              if (current != null && current.rating > 0) ...[
                                const SizedBox(width: 4),
                                const Icon(
                                  Iconsax.star5,
                                  color: Color(0xFFD4AF37),
                                  size: 11,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  TFormatter.formatNumber(
                                    current.rating,
                                    locale: context.localeCode,
                                  ),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10.5,
                                    color: palette.textPrimary,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),

                      // Price & Action Button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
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
                                        fontSize: 14.0,
                                        color: palette.primary,
                                      ),
                                ),
                                if (current != null && current.hasDiscount)
                                  Text(
                                    TFormatter.formatCurrency(
                                      current.price,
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
                                          fontSize: 10.0,
                                        ),
                                  ),
                              ],
                            ),
                          ),
                          AddToCartContainer(
                            isInCart: isInCart,
                            onPressed: () {
                              if (current != null) {
                                _handleAddToCart(context, current);
                              }
                            },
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
    );
  }
}
