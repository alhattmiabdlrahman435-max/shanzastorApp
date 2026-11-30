import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/brand_card_view_model.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_cached_image.dart';
import 'package:t_store/core/widgets/app_card.dart';

/// Premium Brand Card conforming to modern design standards:
/// - Distinct logo platter with monochrome tinting & monogram fallback
/// - Verified brand mark properly aligned with reading flow
/// - Elevated typography and subtle depth
class BrandCard extends StatelessWidget {
  const BrandCard({super.key, required this.brandCardModel});

  final BrandCardModel brandCardModel;

  static const _monochromeLogos = [
    'adidas-logo',
    'jordan-logo',
    'apple-logo',
    'zara-logo',
    'nike',
    'puma-logo',
  ];

  bool _isMonochromeAsset(String path) {
    return _monochromeLogos.any((m) => path.contains(m));
  }

  String _getInitials(String name) {
    final clean = name.trim();
    if (clean.isEmpty) return 'B';
    final parts = clean.split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return clean.length >= 2
        ? clean.substring(0, 2).toUpperCase()
        : clean.toUpperCase();
  }

  Widget _buildBrandLogo(BuildContext context, AppPalette palette) {
    final rawImage = brandCardModel.image.trim();
    final isNetwork = rawImage.startsWith('http');
    final isAsset = rawImage.startsWith('assets/');
    final initials = _getInitials(brandCardModel.brandName);

    return Container(
      width: 44,
      height: 44,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: palette.surfaceSecondary,
        borderRadius: BorderRadius.circular(AppRadius.cardMedium),
        border: Border.all(
          color: palette.border.withValues(alpha: 0.6),
          width: 0.8,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.cardMedium - 2),
        child: isNetwork
            ? AppCachedImage(
                imageUrl: rawImage,
                fit: BoxFit.cover,
                errorIcon: Iconsax.shop,
              )
            : isAsset
                ? Padding(
                    padding: const EdgeInsets.all(5),
                    child: Image.asset(
                      rawImage,
                      fit: BoxFit.contain,
                      color: _isMonochromeAsset(rawImage)
                          ? (palette.isDark ? AppColors.white : AppColors.black)
                          : null,
                      errorBuilder: (_, _, _) =>
                          _buildMonogram(context, initials),
                    ),
                  )
                : _buildMonogram(context, initials),
      ),
    );
  }

  Widget _buildMonogram(BuildContext context, String initials) {
    final palette = context.palette;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            palette.primary.withValues(alpha: 0.2),
            palette.primary.withValues(alpha: 0.05),
          ],
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: palette.primary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isEnglish =
        RegExp(r'^[a-zA-Z0-9\s&]+$').hasMatch(brandCardModel.brandName.trim());

    return AppCard(
      onTap: brandCardModel.onTap,
      showBorder: brandCardModel.showBorder,
      withShadow: true,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.sm,
      ),
      borderRadius: AppRadius.card,
      backgroundColor:
          brandCardModel.showBorder ? palette.surface : Colors.transparent,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildBrandLogo(context, palette),
          const SizedBox(width: AppSpacing.sm + 2),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Directionality(
                  textDirection:
                      isEnglish ? TextDirection.ltr : Directionality.of(context),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          brandCardModel.brandName,
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.2,
                                  ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (brandCardModel.isVerified) ...[
                        const SizedBox(width: AppSpacing.xs),
                        Icon(
                          Iconsax.verify5,
                          size: AppSpacing.iconXs,
                          color: palette.primary,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  brandCardModel.productCount > 0
                      ? context.l10n.productsCount(brandCardModel.productCount)
                      : context.l10n.featured,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: brandCardModel.productCount > 0
                            ? palette.textSecondary
                            : palette.primary,
                        fontWeight: brandCardModel.productCount > 0
                            ? FontWeight.normal
                            : FontWeight.w600,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
