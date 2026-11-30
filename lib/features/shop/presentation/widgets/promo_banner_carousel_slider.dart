import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:t_store/core/common/widgets/banner_carousel_slider.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/features/shop/presentation/cubit/banners_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/banners_state.dart';

class PromoBannerCarouselSlider extends StatefulWidget {
  const PromoBannerCarouselSlider({super.key});

  @override
  State<PromoBannerCarouselSlider> createState() =>
      _PromoBannerCarouselSliderState();
}

class _PromoBannerCarouselSliderState extends State<PromoBannerCarouselSlider> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<BannersCubit>();
    if (cubit.state is BannersInitial) {
      cubit.getBanners();
    }
  }

  @override
  Widget build(BuildContext context) {
    final horizontal = AppSpacing.horizontalFor(context);
    final outerHorizontal = (horizontal - 5.0).clamp(0.0, 32.0);

    return BlocBuilder<BannersCubit, BannersState>(
      builder: (context, state) {
        if (state is BannersLoaded) {
          final activeBanners = state.banners
              .where((b) => b.isCurrentlyActive)
              .toList();
          final images = activeBanners.isEmpty
              ? TImages.promoBannerImages
              : activeBanners.map((b) => b.imageUrl).toList();

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: outerHorizontal),
            child: BannerCarouselSlider(images: images),
          );
        }
        if (state is BannersError) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: outerHorizontal),
            child: BannerCarouselSlider(images: TImages.promoBannerImages),
          );
        }
        return const _BannerShimmer();
      },
    );
  }
}

class _BannerShimmer extends StatelessWidget {
  const _BannerShimmer();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final mediaWidth = MediaQuery.sizeOf(context).width;
    final isTablet = mediaWidth >= 600;
    final bannerHeight = isTablet ? 230.0 : (mediaWidth * 0.48).clamp(176.0, 210.0);
    final baseColor = palette.isDark
        ? palette.surfaceMuted
        : const Color(0xFFE5E7EB);
    final highlightColor = palette.isDark
        ? palette.border
        : const Color(0xFFF3F4F6);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.horizontalFor(context),
      ),
      child: Shimmer.fromColors(
        baseColor: baseColor,
        highlightColor: highlightColor,
        child: Container(
          height: bannerHeight,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(22),
          ),
        ),
      ),
    );
  }
}
