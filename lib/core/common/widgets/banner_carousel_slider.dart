import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/common/view_models/rounded_image_view_model.dart';
import 'package:t_store/core/common/widgets/rounded_image.dart';
import 'package:t_store/core/cubits/banner_carousel_slider_cubit_cubit/banner_carousel_slider_cubit.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';

/// Modern Apple HIG promotional banner carousel with continuous platter curvature,
/// soft ambient depth, and grouped frosted indicator pill.
class BannerCarouselSlider extends StatelessWidget {
  const BannerCarouselSlider({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = palette.isDark;
    final mediaWidth = MediaQuery.sizeOf(context).width;
    final isTablet = mediaWidth >= 600;
    final bannerHeight = isTablet ? 230.0 : (mediaWidth * 0.48).clamp(176.0, 210.0);
    const cornerRadius = 22.0;

    return BlocBuilder<BannerCarouselSliderCubit, BannerCarouselSliderState>(
      builder: (context, state) {
        final activeIndex = context
            .read<BannerCarouselSliderCubit>()
            .selectedIndex;

        return Column(
          children: [
            CarouselSlider(
              options: CarouselOptions(
                viewportFraction: 1.0,
                height: bannerHeight,
                autoPlay: images.length > 1,
                autoPlayInterval: const Duration(seconds: 4),
                autoPlayAnimationDuration: const Duration(milliseconds: 650),
                autoPlayCurve: Curves.easeOutCubic,
                clipBehavior: Clip.hardEdge,
                enableInfiniteScroll: images.length > 1,
                padEnds: false,
                onPageChanged: (index, reason) => context
                    .read<BannerCarouselSliderCubit>()
                    .changeIndex(index),
              ),
              items: List.generate(
                images.length,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: GestureDetector(
                    onTap: () {
                      HapticFeedback.lightImpact();
                    },
                    child: Container(
                      width: double.infinity,
                      height: bannerHeight,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(cornerRadius),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.12)
                              : palette.border.withValues(alpha: 0.70),
                          width: 1.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: isDark ? 0.38 : 0.08,
                            ),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: isDark ? 0.20 : 0.03,
                            ),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(cornerRadius),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            RoundedImage(
                              roundedImageModel: RoundedImageModel(
                                image: images[index],
                                isNetworkImage: images[index].startsWith('http'),
                                applyImageRadius: false,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: bannerHeight,
                              ),
                            ),
                            // Subtle ambient gradient sheen for depth
                            Positioned.fill(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(
                                        alpha: isDark ? 0.22 : 0.08,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            // Grouped Apple-style frosted pill indicator
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4.5),
                decoration: BoxDecoration(
                  color: isDark
                      ? palette.surfaceSecondary.withValues(alpha: 0.80)
                      : palette.surface.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.10)
                        : palette.border.withValues(alpha: 0.70),
                    width: 0.8,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: isDark ? 0.25 : 0.04,
                      ),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(images.length, (index) {
                    final isActive = index == activeIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 280),
                      curve: Curves.easeOutCubic,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: isActive ? 22 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: isActive
                            ? palette.primary
                            : (isDark
                                ? Colors.white.withValues(alpha: 0.25)
                                : palette.borderStrong.withValues(alpha: 0.55)),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
