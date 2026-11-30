import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/auth/presentation/logic/on_boarding/on_boarding_cubit.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    return Semantics(
      button: true,
      label: l10n.nextPageTooltip,
      child: Tooltip(
        message: l10n.nextPageTooltip,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            backgroundColor: palette.primary,
            foregroundColor: AppColors.white,
            minimumSize: const Size(56, 56),
            padding: EdgeInsets.zero,
          ),
          onPressed: () {
            context.read<OnBoardingCubit>().goToNextPage(context);
          },
          child: Icon(
            context.isRtl ? Iconsax.arrow_left_2 : Iconsax.arrow_right_3,
            size: 22,
          ),
        ),
      ),
    );
  }
}
