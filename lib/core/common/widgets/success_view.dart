import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/success_view_model.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';

class SuccessView extends StatelessWidget {
  const SuccessView({super.key, required this.successModel});

  final SuccessModel successModel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final screenWidth = MediaQuery.sizeOf(context).width;

    return AppScaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.horizontalFor(context),
            vertical: AppSpacing.xxxl,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image(
                  width: (screenWidth * 0.6).clamp(160.0, 260.0),
                  image: AssetImage(successModel.image),
                ),
                const SizedBox(height: AppSpacing.xxxl),
                Text(
                  successModel.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  successModel.subTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: palette.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxxl),
                AppButton.primary(
                  label: successModel.buttonText,
                  onPressed: () {
                    if (successModel.onButtonPressed != null) {
                      successModel.onButtonPressed!(context);
                    } else {
                      successModel.onPressed?.call();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
