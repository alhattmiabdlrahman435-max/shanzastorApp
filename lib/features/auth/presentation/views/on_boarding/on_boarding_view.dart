import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/features/auth/presentation/logic/on_boarding/on_boarding_cubit.dart';
import 'package:t_store/features/auth/presentation/view_models/on_boarding_model.dart';
import 'package:t_store/features/auth/presentation/widgets/on_boarding_dot_navigation.dart';
import 'package:t_store/features/auth/presentation/widgets/on_boarding_next_button.dart';
import 'package:t_store/features/auth/presentation/widgets/on_boarding_page.dart';
import 'package:t_store/features/auth/presentation/widgets/on_boarding_skip_button.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<OnBoardingCubit, OnBoardingState>(
      builder: (context, state) {
        final onBoardingCubit = context.read<OnBoardingCubit>();
        final pageController = onBoardingCubit.pageController;

        return AppScaffold(
          dismissKeyboardOnTap: false,
          body: Column(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.only(
                  top: AppSpacing.sm,
                  end: AppSpacing.horizontalFor(context),
                ),
                child: const Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: OnBoardingSkipButton(),
                ),
              ),
              Expanded(
                child: PageView(
                  controller: pageController,
                  onPageChanged: onBoardingCubit.updatePageIndicator,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    OnBoardingPage(
                      onBoardingModel: OnBoardingModel(
                        image: TImages.onBoardingImage1,
                        title: l10n.onBoardingTitle1,
                        subTitle: l10n.onBoardingSubTitle1,
                      ),
                    ),
                    OnBoardingPage(
                      onBoardingModel: OnBoardingModel(
                        image: TImages.onBoardingImage2,
                        title: l10n.onBoardingTitle2,
                        subTitle: l10n.onBoardingSubTitle2,
                      ),
                    ),
                    OnBoardingPage(
                      onBoardingModel: OnBoardingModel(
                        image: TImages.onBoardingImage3,
                        title: l10n.onBoardingTitle3,
                        subTitle: l10n.onBoardingSubTitle3,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.horizontalFor(context),
                  vertical: AppSpacing.xxl,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [OnBoardingDotNavigation(), OnBoardingNextButton()],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
