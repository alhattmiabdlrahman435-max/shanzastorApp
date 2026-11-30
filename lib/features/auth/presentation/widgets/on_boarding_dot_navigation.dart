import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/features/auth/presentation/logic/on_boarding/on_boarding_cubit.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return SmoothPageIndicator(
      controller: context.read<OnBoardingCubit>().pageController,
      count: 3,
      axisDirection: Axis.horizontal,
      onDotClicked: context.read<OnBoardingCubit>().dotNavigationClicked,
      effect: ExpandingDotsEffect(
        dotHeight: 8,
        dotWidth: 8,
        expansionFactor: 3,
        spacing: 6,
        dotColor: palette.borderStrong,
        activeDotColor: palette.primary,
      ),
    );
  }
}
