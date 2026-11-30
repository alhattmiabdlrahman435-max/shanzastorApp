import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/widgets/navigation_menu.dart';
import 'package:t_store/core/cubits/navigation_menu_cubit/navigation_menu_cubit.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/utils/validators/validation.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_text_field.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/auth/presentation/views/password_configuration/forget_password_view.dart';
import 'package:t_store/features/auth/presentation/views/signup/sign_up_view.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/shop/presentation/controller/shop_cubit.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_cubit.dart';

class LoginFormSection extends StatefulWidget {
  const LoginFormSection({super.key});

  @override
  State<LoginFormSection> createState() => _LoginFormSectionState();
}

class _LoginFormSectionState extends State<LoginFormSection> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      THelperFunctions.hideKeyboard();
      context.read<AuthCubit>().signIn(
        phone: TValidator.normalizePhoneNumber(_phoneController.text),
        password: _passwordController.text.trim(),
      );
    }
  }

  void _navigateToHome(BuildContext context, {required bool isAuthenticated}) {
    if (isAuthenticated) {
      try {
        context.read<CartCubit>().getCartItems();
      } catch (_) {}
      try {
        context.read<WishlistCubit>().getWishlist();
      } catch (_) {}
    }

    THelperFunctions.navigateReplacementToScreen(
      context,
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => sl<NavigationMenuCubit>()),
          if (sl.isRegistered<ShopCubit>())
            BlocProvider(
              create: (context) =>
                  sl<ShopCubit>()
                    ..getSortedProducts(sortBy: 'rating', sortType: 'desc'),
            ),
        ],
        child: const NavigationMenu(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated || state is AuthGuest) {
          THelperFunctions.showSnackBar(
            context: context,
            message: state is AuthGuest
                ? l10n.guestModeWelcome
                : l10n.welcomeBack,
            type: SnackBarType.success,
          );

          _navigateToHome(context, isAuthenticated: state is AuthAuthenticated);
        } else if (state is AuthError) {
          THelperFunctions.showSnackBar(
            context: context,
            message: state.message,
            type: SnackBarType.error,
          );
        } else if (state is AuthEmailConfirmationRequired) {
          THelperFunctions.showSnackBar(
            context: context,
            message: l10n.pleaseConfirmEmailMessage(state.email),
            type: SnackBarType.warning,
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                AppTextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.telephoneNumber],
                  textDirection: TextDirection.ltr,
                  prefixIcon: Iconsax.call,
                  labelText: l10n.phoneNo,
                  hintText: '05XXXXXXXX',
                  validator: (value) =>
                      TValidator.validatePhoneNumber(value, l10n: l10n),
                ),
                const SizedBox(height: AppSpacing.formFieldGap),
                AppTextField(
                  controller: _passwordController,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.password],
                  textDirection: TextDirection.ltr,
                  prefixIcon: Iconsax.password_check,
                  labelText: l10n.password,
                  onFieldSubmitted: (_) {
                    if (!isLoading) _handleLogin();
                  },
                  validator: (value) => TValidator.validateRequired(
                    value,
                    message: l10n.passwordRequired,
                    l10n: l10n,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () {
                          setState(() => _rememberMe = !_rememberMe);
                        },
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            minHeight: AppSpacing.minTouchTarget,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Checkbox(
                                value: _rememberMe,
                                onChanged: (value) {
                                  setState(() {
                                    _rememberMe = value ?? true;
                                  });
                                },
                              ),
                              Text(l10n.rememberMe),
                            ],
                          ),
                        ),
                      ),
                      AppButton.text(
                        label: l10n.forgetPassword,
                        onPressed: () {
                          THelperFunctions.navigateToScreen(
                            context,
                            const ForgetPasswordView(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                AppButton.primary(
                  label: l10n.signIn,
                  isLoading: isLoading,
                  loadingLabel: l10n.loading,
                  onPressed: _handleLogin,
                ),
                const SizedBox(height: AppSpacing.md),
                AppButton.secondary(
                  label: l10n.createAccount,
                  onPressed: isLoading
                      ? null
                      : () {
                          THelperFunctions.navigateToScreen(
                            context,
                            const SignUpView(),
                          );
                        },
                ),
                const SizedBox(height: AppSpacing.sm),
                AppButton.text(
                  label: l10n.continueAsGuest,
                  fullWidth: true,
                  onPressed: isLoading
                      ? null
                      : () {
                          THelperFunctions.hideKeyboard();
                          context.read<AuthCubit>().signInAsGuest();
                        },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
