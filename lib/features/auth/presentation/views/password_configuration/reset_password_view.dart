import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_app_bar.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key, this.email});

  final String? email;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;

    return AppScaffold(
      dismissKeyboardOnTap: false,
      appBar: AppAppBar(
        actions: [
          IconButton(
            tooltip: l10n.closeButtonTooltip,
            onPressed: () {
              THelperFunctions.navigateReplacementToScreen(
                context,
                const LoginView(),
              );
            },
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: AppSpacing.pagePadding(context),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              children: [
                Image(
                  width: (width * 0.56).clamp(160.0, 250.0),
                  image: const AssetImage(TImages.deliveredEmailIllustration),
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  l10n.changeYourPasswordTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                if (email != null && email!.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    email!,
                    textDirection: TextDirection.ltr,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: palette.primary,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                Text(
                  l10n.changeYourPasswordSubTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: palette.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxxl),
                AppButton.primary(
                  label: l10n.done,
                  onPressed: () {
                    THelperFunctions.navigateReplacementToScreen(
                      context,
                      const LoginView(),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                AppButton.text(
                  label: l10n.resendEmail,
                  fullWidth: true,
                  onPressed: () {
                    if (email != null && email!.isNotEmpty) {
                      context.read<AuthCubit>().resetPassword(email!);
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
