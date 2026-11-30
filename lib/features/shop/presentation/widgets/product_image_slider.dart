import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/services/share_service.dart';
import 'package:t_store/core/common/view_models/circular_icon_view_model.dart';
import 'package:t_store/core/common/widgets/circular_icon.dart';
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
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/presentation/widgets/product_gallery_viewer_dialog.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_cubit.dart';

/// Ultra-modern luxury hero image gallery with interactive swipe, pinch-to-zoom dialog,
/// frosted glass floating controls, and dynamic thumbnail carousel.
class ProductImageSlider extends StatefulWidget {
  const ProductImageSlider({
    super.key,
    this.product,
    this.selectedImageIndex,
    this.onImageChanged,
  });

  final ProductEntity? product;
  final int? selectedImageIndex;
  final ValueChanged<int>? onImageChanged;

  @override
  State<ProductImageSlider> createState() => _ProductImageSliderState();
}

class _ProductImageSliderState extends State<ProductImageSlider> {
  late PageController _pageController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedImageIndex ?? 0;
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void didUpdateWidget(covariant ProductImageSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedImageIndex != null &&
        widget.selectedImageIndex != _selectedIndex) {
      final images = _resolveImages();
      if (widget.selectedImageIndex! >= 0 &&
          widget.selectedImageIndex! < images.length) {
        _selectedIndex = widget.selectedImageIndex!;
        if (_pageController.hasClients) {
          _pageController.animateToPage(
            _selectedIndex,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<String> _resolveImages() {
    final product = widget.product;
    if (product == null) return const [];
    final all = <String>[
      ...product.images.where((e) => e.trim().isNotEmpty),
      if (product.thumbnail != null &&
          product.thumbnail!.trim().isNotEmpty &&
          !product.images.contains(product.thumbnail))
        product.thumbnail!.trim(),
    ];
    if (all.isEmpty) {
      all.add(TImages.productImage13);
    }
    return all;
  }

  bool _isGuest(BuildContext context) {
    try {
      final authState = context.read<AuthCubit>().state;
      return authState is AuthGuest || authState is AuthUnauthenticated;
    } catch (_) {
      return false;
    }
  }

  void _toggleWishlist(BuildContext context) {
    final product = widget.product;
    if (product == null) return;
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

  Future<void> _shareProduct(BuildContext context) async {
    final product = widget.product;
    if (product == null) return;
    final l10n = context.l10n;
    final locale = context.localeCode;
    final name = product.name;
    final price = TFormatter.formatCurrency(
      product.effectivePrice,
      locale: locale,
      symbol: l10n.currencySymbol,
    );

    final productUrl = 'https://shanza.app/product/${product.id}';
    final shareMessage = context.isRtl
        ? '🛍️ تسوق الآن من شـانـزا:\n$name\n💰 السعر: $price\n\n🔗 رابط المنتج:\n$productUrl'
        : '🛍️ Check out this item on SHANZA:\n$name\n💰 Price: $price\n\n🔗 Product link:\n$productUrl';

    HapticFeedback.lightImpact();
    await ShareService.share(
      text: shareMessage,
      title: name,
    );
  }

  void _openGallery(List<String> images, int initialIndex) {
    HapticFeedback.lightImpact();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductGalleryViewerDialog(
          images: images,
          initialIndex: initialIndex,
          productName: widget.product?.name ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final locale = context.localeCode;
    final images = _resolveImages();
    final safeIndex = images.isNotEmpty
        ? _selectedIndex.clamp(0, images.length - 1)
        : 0;
    final topPadding = MediaQuery.of(context).padding.top;
    final isDark = palette.isDark;

    bool isInWishlist = false;
    if (widget.product != null) {
      try {
        isInWishlist = context.watch<WishlistCubit>().isInWishlist(
          widget.product!.id,
        );
      } catch (_) {}
    }

    return Column(
      children: [
        // 1. Hero Gallery Container
        Container(
          height: 380 + topPadding,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                palette.surfaceSecondary,
                palette.surface,
              ],
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Swipeable Image Carousel
              GestureDetector(
                onTap: () => _openGallery(images, safeIndex),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: images.length,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                    widget.onImageChanged?.call(index);
                  },
                  itemBuilder: (context, index) {
                    return Hero(
                      tag: 'product_image_${widget.product?.id}_$index',
                      child: SizedBox.expand(
                        child: AppCachedImage(
                          imageUrl: images[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Top Protection Gradient for Action Bar
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: topPadding + 80,
                child: const IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black45,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Bottom Protection Gradient for Thumbnails & Badges
              if (images.length > 1)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: 110,
                  child: const IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black45,
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

              // Floating Frosted Glass Action Bar (Top)
              Positioned(
                top: topPadding + 10,
                left: AppSpacing.lg,
                right: AppSpacing.lg,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Back Button
                    _buildFrostedButton(
                      context: context,
                      icon: context.isRtl
                          ? Iconsax.arrow_right_3
                          : Iconsax.arrow_left_2,
                      tooltip: l10n.backButtonTooltip,
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        Navigator.of(context).maybePop();
                      },
                    ),

                    // Actions Row: Share + Wishlist
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Share Button
                        _buildFrostedButton(
                          context: context,
                          icon: Iconsax.share,
                          tooltip: l10n.shareProductTooltip,
                          onPressed: () => _shareProduct(context),
                        ),
                        const SizedBox(width: AppSpacing.sm),

                        // Wishlist / Heart Button (with 0ms Spring Bounce)
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: AppShadows.floatingButtonShadow(context),
                          ),
                          child: CircularIcon(
                            tooltip: isInWishlist
                                ? l10n.removeFromWishlistTooltip
                                : l10n.addToWishlistTooltip,
                            circularIconModel: CircularIconModel(
                              height: 44,
                              width: 44,
                              iconSize: 22,
                              icon: isInWishlist ? Iconsax.heart5 : Iconsax.heart,
                              color: isInWishlist
                                  ? palette.error
                                  : (isDark ? Colors.white : palette.textPrimary),
                              backgroundColor: isDark
                                  ? const Color(0xFF1E2430).withValues(alpha: 0.85)
                                  : Colors.white.withValues(alpha: 0.85),
                              onPressed: () => _toggleWishlist(context),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Floating Photo Counter Pill (Bottom Start)
              if (images.length > 1)
                PositionedDirectional(
                  bottom: images.length > 1 ? 84 : 16,
                  start: AppSpacing.lg,
                  child: GestureDetector(
                    onTap: () => _openGallery(images, safeIndex),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.black.withValues(alpha: 0.5)
                                : Colors.white.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isDark
                                  ? Colors.white.withValues(alpha: 0.15)
                                  : Colors.black.withValues(alpha: 0.08),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Iconsax.gallery,
                                size: 14,
                                color: palette.textSecondary,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                '${TFormatter.formatNumber(safeIndex + 1, locale: locale)} / ${TFormatter.formatNumber(images.length, locale: locale)}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: palette.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              // Fullscreen Hint Pill (Bottom End)
              PositionedDirectional(
                bottom: images.length > 1 ? 84 : 16,
                end: AppSpacing.lg,
                child: GestureDetector(
                  onTap: () => _openGallery(images, safeIndex),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.black.withValues(alpha: 0.5)
                              : Colors.white.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.15)
                                : Colors.black.withValues(alpha: 0.08),
                          ),
                        ),
                        child: Icon(
                          Iconsax.scan,
                          size: 15,
                          color: palette.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Modern Floating Thumbnail Strip (Over Bottom)
              if (images.length > 1)
                Positioned(
                  bottom: 12,
                  left: 0,
                  right: 0,
                  child: SizedBox(
                    height: 60,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      itemCount: images.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: AppSpacing.sm),
                      itemBuilder: (context, index) {
                        final isSelected = index == safeIndex;
                        return GestureDetector(
                          onTap: () {
                            HapticFeedback.selectionClick();
                            setState(() {
                              _selectedIndex = index;
                            });
                            _pageController.animateToPage(
                              index,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 60,
                            height: 60,
                            padding: const EdgeInsets.all(AppSpacing.xxs),
                            decoration: BoxDecoration(
                              color: palette.surface,
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                              border: Border.all(
                                color: isSelected
                                    ? palette.primary
                                    : palette.border,
                                width: isSelected ? 2 : 1,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: palette.primary
                                            .withValues(alpha: 0.3),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ]
                                  : AppShadows.cardFor(context),
                            ),
                            child: ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(AppRadius.lg - 3),
                              child: AppCachedImage(
                                imageUrl: images[index],
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFrostedButton({
    required BuildContext context,
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    final palette = context.palette;
    final isDark = palette.isDark;

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDark
                ? const Color(0xFF1E2430).withValues(alpha: 0.85)
                : Colors.white.withValues(alpha: 0.85),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.15)
                  : Colors.black.withValues(alpha: 0.08),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: IconButton(
            tooltip: tooltip,
            padding: EdgeInsets.zero,
            icon: Icon(
              icon,
              color: isDark ? Colors.white : palette.textPrimary,
              size: 20,
            ),
            onPressed: onPressed,
          ),
        ),
      ),
    );
  }
}
