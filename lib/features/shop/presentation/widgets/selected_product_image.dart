import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shimmer/shimmer.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';

class SelectedProductImage extends StatelessWidget {
  const SelectedProductImage({super.key, this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final resolvedImage = (imageUrl != null && imageUrl!.trim().isNotEmpty)
        ? imageUrl!.trim()
        : TImages.productImage13;
    final isNetwork = resolvedImage.startsWith('http');
    final baseColor = palette.isDark
        ? palette.surfaceMuted
        : const Color(0xFFE5E7EB);
    final highlightColor = palette.isDark
        ? palette.border
        : const Color(0xFFF3F4F6);

    return SizedBox(
      height: 330,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xxxl,
          AppSpacing.xxxl + 16,
          AppSpacing.xxxl,
          AppSpacing.xxxl + 24,
        ),
        child: Center(
          child: isNetwork
              ? CachedNetworkImage(
                  imageUrl: resolvedImage,
                  fit: BoxFit.contain,
                  placeholderFadeInDuration: Duration.zero,
                  placeholder: (_, _) => Shimmer.fromColors(
                    baseColor: baseColor,
                    highlightColor: highlightColor,
                    child: Container(
                      width: 210,
                      height: 210,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                    ),
                  ),
                  errorWidget: (_, _, _) => Icon(
                    Iconsax.image,
                    size: 56,
                    color: palette.textSecondary,
                  ),
                )
              : Image(image: AssetImage(resolvedImage), fit: BoxFit.contain),
        ),
      ),
    );
  }
}
