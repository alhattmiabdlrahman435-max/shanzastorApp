import 'package:flutter/material.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/features/shop/domain/entities/coupon_validation_entity.dart';
import 'package:t_store/features/shop/domain/repositories/storefront_config_repository.dart';

class CouponCode extends StatefulWidget {
  const CouponCode({
    super.key,
    this.onApply,
    this.subtotal = 0,
    this.onCouponValidated,
  });

  final ValueChanged<String>? onApply;
  final double subtotal;
  final ValueChanged<CouponValidationEntity?>? onCouponValidated;

  @override
  State<CouponCode> createState() => _CouponCodeState();
}

class _CouponCodeState extends State<CouponCode> {
  final _controller = TextEditingController();
  bool _isValidating = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _apply() async {
    if (_isValidating) return;
    final l10n = context.l10n;
    final code = _controller.text.trim();
    THelperFunctions.hideKeyboard();
    if (code.isEmpty) {
      widget.onCouponValidated?.call(null);
      THelperFunctions.showSnackBar(
        context: context,
        message: l10n.promoCodeInvalid,
        type: SnackBarType.warning,
      );
      return;
    }

    if (widget.subtotal > 0 && sl.isRegistered<StorefrontConfigRepository>()) {
      setState(() => _isValidating = true);
      final result = await sl<StorefrontConfigRepository>().validateCoupon(
        code: code,
        subtotal: widget.subtotal,
      );
      if (!mounted) return;
      setState(() => _isValidating = false);

      result.fold(
        (err) {
          widget.onCouponValidated?.call(null);
          THelperFunctions.showSnackBar(
            context: context,
            message: err,
            type: SnackBarType.error,
          );
        },
        (validation) {
          if (validation.valid) {
            widget.onCouponValidated?.call(validation);
            widget.onApply?.call(validation.code ?? code);
            THelperFunctions.showSnackBar(
              context: context,
              message: l10n.promoCodeApplied,
              type: SnackBarType.success,
            );
          } else {
            widget.onCouponValidated?.call(null);
            widget.onApply?.call('');
            THelperFunctions.showSnackBar(
              context: context,
              message: validation.reason ?? l10n.promoCodeInvalid,
              type: SnackBarType.warning,
            );
          }
        },
      );
      return;
    }

    widget.onApply?.call(code);
    THelperFunctions.showSnackBar(
      context: context,
      message: l10n.promoCodeApplied,
      type: SnackBarType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AppCard(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: _controller,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _apply(),
              decoration: InputDecoration(
                filled: false,
                hintText: l10n.promoCodeHint,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: AppSpacing.md,
                ),
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          AppButton.secondary(
            label: l10n.apply,
            isLoading: _isValidating,
            fullWidth: false,
            onPressed: _apply,
          ),
        ],
      ),
    );
  }
}
