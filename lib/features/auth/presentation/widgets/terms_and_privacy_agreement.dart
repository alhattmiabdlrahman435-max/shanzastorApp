import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

class TermsAndPrivacyAgreement extends StatelessWidget {
  const TermsAndPrivacyAgreement({
    super.key,
    this.value = true,
    this.onChanged,
  });

  final bool value;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final linkStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: palette.primary,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
      decorationColor: palette.primary,
    );

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => onChanged?.call(!value),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
        child: Row(
          children: [
            Checkbox(value: value, onChanged: onChanged ?? (_) {}),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: palette.textSecondary,
                  ),
                  children: [
                    TextSpan(text: l10n.iAgreeTo),
                    TextSpan(text: l10n.privacyPolicy, style: linkStyle),
                    TextSpan(text: l10n.and),
                    TextSpan(text: l10n.termsOfUse, style: linkStyle),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
