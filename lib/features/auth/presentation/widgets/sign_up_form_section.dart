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
import 'package:t_store/features/auth/presentation/views/signup/verify_email_view.dart';
import 'package:t_store/features/auth/presentation/widgets/terms_and_privacy_agreement.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/shop/presentation/controller/shop_cubit.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_cubit.dart';

class SignUpFormSection extends StatefulWidget {
  const SignUpFormSection({super.key});

  @override
  State<SignUpFormSection> createState() => _SignUpFormSectionState();
}

class _SignUpFormSectionState extends State<SignUpFormSection> {
  final _formKey = GlobalKey<FormState>();
  bool _agreeToTerms = true;

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _navigateToHome(BuildContext context) {
    try {
      context.read<CartCubit>().getCartItems();
    } catch (_) {}
    try {
      context.read<WishlistCubit>().getWishlist();
    } catch (_) {}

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

  void _handleRegistration() {
    if (!_agreeToTerms) {
      THelperFunctions.showSnackBar(
        context: context,
        message: context.l10n.mustAgreeToTerms,
        type: SnackBarType.warning,
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      THelperFunctions.hideKeyboard();
      context.read<AuthCubit>().signUp(
        password: _passwordController.text.trim(),
        fullName:
            '${_firstNameController.text.trim()} ${_lastNameController.text.trim()}',
        phone: TValidator.normalizePhoneNumber(_phoneController.text),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          THelperFunctions.showSnackBar(
            context: context,
            message: l10n.yourAccountCreatedTitle,
            type: SnackBarType.success,
          );
          _navigateToHome(context);
        } else if (state is AuthEmailConfirmationRequired) {
          THelperFunctions.showSnackBar(
            context: context,
            message: l10n.confirmEmailSentMessage(state.email),
            type: SnackBarType.success,
          );

          THelperFunctions.navigateReplacementToScreen(
            context,
            VerifyEmailView(email: state.email),
          );
        } else if (state is AuthError) {
          THelperFunctions.showSnackBar(
            context: context,
            message: state.message,
            type: SnackBarType.error,
          );
        }
      },
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _firstNameController,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.givenName],
                    prefixIcon: Iconsax.user,
                    labelText: l10n.firstName,
                    validator: (value) => TValidator.validateRequired(
                      value,
                      message: l10n.firstNameRequired,
                      l10n: l10n,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AppTextField(
                    controller: _lastNameController,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.familyName],
                    prefixIcon: Iconsax.user,
                    labelText: l10n.lastName,
                    validator: (value) => TValidator.validateRequired(
                      value,
                      message: l10n.lastNameRequired,
                      l10n: l10n,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.formFieldGap),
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
              controller: _addressController,
              keyboardType: TextInputType.streetAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.fullStreetAddress],
              prefixIcon: Iconsax.location,
              labelText: l10n.address,
              validator: (value) => TValidator.validateRequired(
                value,
                message: l10n.addressRequired,
                l10n: l10n,
              ),
            ),
            const SizedBox(height: AppSpacing.formFieldGap),
            AppTextField(
              controller: _passwordController,
              isPassword: true,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.newPassword],
              textDirection: TextDirection.ltr,
              prefixIcon: Iconsax.password_check,
              labelText: l10n.password,
              validator: (value) =>
                  TValidator.validatePassword(value, l10n: l10n),
            ),
            const SizedBox(height: AppSpacing.formFieldGap),
            AppTextField(
              controller: _confirmPasswordController,
              isPassword: true,
              textInputAction: TextInputAction.done,
              textDirection: TextDirection.ltr,
              prefixIcon: Iconsax.password_check,
              labelText: l10n.confirmPassword,
              onFieldSubmitted: (_) => _handleRegistration(),
              validator: (value) => TValidator.validateConfirmPassword(
                value,
                _passwordController,
                l10n: l10n,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            TermsAndPrivacyAgreement(
              value: _agreeToTerms,
              onChanged: (value) {
                setState(() {
                  _agreeToTerms = value ?? false;
                });
              },
            ),
            const SizedBox(height: AppSpacing.xxl),
            BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                return AppButton.primary(
                  label: l10n.createAccount,
                  isLoading: state is AuthLoading,
                  loadingLabel: l10n.loading,
                  onPressed: _handleRegistration,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
