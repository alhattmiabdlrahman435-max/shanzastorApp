import 'package:flutter/material.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/supabase/supabase_service.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/auth/domain/repositories/auth_repository.dart';

class SignInMethodsSection extends StatelessWidget {
  const SignInMethodsSection({super.key});

  Future<void> _handleOAuth(
    BuildContext context, {
    required String providerName,
    required Future<bool> Function(AuthRepository repo) signInCall,
  }) async {
    try {
      if (sl.isRegistered<AuthRepository>()) {
        final started = await signInCall(sl<AuthRepository>());
        if (!started && context.mounted) {
          THelperFunctions.showSnackBar(
            context: context,
            message: context.l10n.socialSignInUnavailable(providerName),
            type: SnackBarType.warning,
          );
        }
        return;
      }
      final started = providerName == 'Google'
          ? await SupabaseService.instance.signInWithGoogle()
          : await SupabaseService.instance.signInWithFacebook();
      if (!started && context.mounted) {
        THelperFunctions.showSnackBar(
          context: context,
          message: context.l10n.socialSignInUnavailable(providerName),
          type: SnackBarType.warning,
        );
      }
    } catch (_) {
      if (context.mounted) {
        THelperFunctions.showSnackBar(
          context: context,
          message: context.l10n.socialSignInUnavailable(providerName),
          type: SnackBarType.warning,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _OAuthCircleButton(
          tooltip: 'Google',
          imageAsset: TImages.google,
          borderColor: palette.border,
          surfaceColor: palette.surface,
          onPressed: () => _handleOAuth(
            context,
            providerName: 'Google',
            signInCall: (repo) async =>
                (await repo.signInWithGoogle()).getOrElse(() => false),
          ),
        ),
        const SizedBox(width: AppSpacing.lg),
        _OAuthCircleButton(
          tooltip: 'Facebook',
          imageAsset: TImages.facebook,
          borderColor: palette.border,
          surfaceColor: palette.surface,
          onPressed: () => _handleOAuth(
            context,
            providerName: 'Facebook',
            signInCall: (repo) async =>
                (await repo.signInWithFacebook()).getOrElse(() => false),
          ),
        ),
      ],
    );
  }
}

class _OAuthCircleButton extends StatelessWidget {
  const _OAuthCircleButton({
    required this.tooltip,
    required this.imageAsset,
    required this.borderColor,
    required this.surfaceColor,
    required this.onPressed,
  });

  final String tooltip;
  final String imageAsset;
  final Color borderColor;
  final Color surfaceColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: surfaceColor,
          shape: CircleBorder(side: BorderSide(color: borderColor)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: SizedBox(
              width: 48,
              height: 48,
              child: Center(
                child: Image(
                  height: 22,
                  width: 22,
                  image: AssetImage(imageAsset),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
