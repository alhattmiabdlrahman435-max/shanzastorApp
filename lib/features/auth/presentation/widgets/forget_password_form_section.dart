import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/utils/validators/validation.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_text_field.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/auth/presentation/views/password_configuration/reset_password_view.dart';

class ForgetPasswordFormSection extends StatefulWidget {
  const ForgetPasswordFormSection({super.key});

  @override
  State<ForgetPasswordFormSection> createState() =>
      _ForgetPasswordFormSectionState();
}

class _ForgetPasswordFormSectionState extends State<ForgetPasswordFormSection> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      THelperFunctions.hideKeyboard();
      context.read<AuthCubit>().resetPassword(_emailController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthPasswordResetSent) {
          THelperFunctions.showSnackBar(
            context: context,
            message: l10n.passwordResetEmailSentMessage(state.email),
            type: SnackBarType.success,
          );
          THelperFunctions.navigateReplacementToScreen(
            context,
            ResetPasswordView(email: state.email),
          );
        } else if (state is AuthError) {
          THelperFunctions.showSnackBar(
            context: context,
            message: state.message,
            type: SnackBarType.error,
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.email],
                textDirection: TextDirection.ltr,
                prefixIcon: Iconsax.direct_right,
                labelText: l10n.email,
                onFieldSubmitted: (_) {
                  if (!isLoading) _submit();
                },
                validator: (value) =>
                    TValidator.validateEmail(value, l10n: l10n),
              ),
              const SizedBox(height: AppSpacing.xxl),
              AppButton.primary(
                label: l10n.submit,
                isLoading: isLoading,
                loadingLabel: l10n.loading,
                onPressed: _submit,
              ),
            ],
          ),
        );
      },
    );
  }
}
