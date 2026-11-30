import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_app_bar.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/features/auth/domain/repositories/auth_repository.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';
import 'package:t_store/features/auth/presentation/widgets/email_verified_successfully.dart';

class VerifyEmailView extends StatefulWidget {
  const VerifyEmailView({super.key, this.email});

  final String? email;

  @override
  State<VerifyEmailView> createState() => _VerifyEmailViewState();
}

class _VerifyEmailViewState extends State<VerifyEmailView> {
  bool _isResending = false;

  Future<void> _resendConfirmation() async {
    final email = widget.email;
    if (email == null || email.isEmpty || !sl.isRegistered<AuthRepository>()) {
      return;
    }
    setState(() => _isResending = true);
    final res = await sl<AuthRepository>().resendConfirmation(email);
    if (!mounted) return;
    setState(() => _isResending = false);
    res.fold(
      (err) => THelperFunctions.showSnackBar(
        context: context,
        message: err,
        type: SnackBarType.error,
      ),
      (_) => THelperFunctions.showSnackBar(
        context: context,
        message: context.l10n.confirmEmailSentMessage(email),
        type: SnackBarType.success,
      ),
    );
  }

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
                  l10n.confirmEmailTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                if (widget.email != null && widget.email!.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    widget.email!,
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
                  l10n.confirmEmailSubTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: palette.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxxl),
                AppButton.primary(
                  label: l10n.continueText,
                  onPressed: () {
                    THelperFunctions.navigateReplacementToScreen(
                      context,
                      const EmailVerifiedSuccessfully(),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                AppButton.text(
                  label: l10n.resendEmail,
                  fullWidth: true,
                  isLoading: _isResending,
                  onPressed: _resendConfirmation,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
