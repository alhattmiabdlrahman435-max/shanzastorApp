import 'package:flutter/material.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';

class CheckoutButton extends StatelessWidget {
  const CheckoutButton({
    super.key,
    this.onPressed,
    this.isEnabled = true,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final bool isEnabled;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return AppButton.primary(
      label: context.l10n.checkoutNow,
      isLoading: isLoading,
      onPressed: isEnabled ? (onPressed ?? () {}) : null,
    );
  }
}
