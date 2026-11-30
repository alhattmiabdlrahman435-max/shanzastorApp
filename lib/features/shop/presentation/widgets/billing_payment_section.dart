import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/shop/domain/entities/payment_account_entity.dart';

class BillingPaymentSection extends StatelessWidget {
  const BillingPaymentSection({
    super.key,
    this.selectedMethod = 'cash',
    this.onMethodChanged,
    this.paymentAccounts = const [],
  });

  final String selectedMethod;
  final ValueChanged<String>? onMethodChanged;
  final List<PaymentAccountEntity> paymentAccounts;

  static const List<String> availableMethods = [
    'cash',
    'kuraimi',
    'one_cash',
    'mfloos',
    'floosak',
    'jaib',
    'jawali',
    'exchange_transfer',
  ];

  List<String> get _effectiveMethodCodes {
    if (paymentAccounts.isNotEmpty) {
      return paymentAccounts.map((a) => a.methodCode).toList();
    }
    return availableMethods;
  }

  PaymentAccountEntity? _findAccount(String methodCode) {
    for (final account in paymentAccounts) {
      if (account.methodCode == methodCode) return account;
    }
    return null;
  }

  IconData _methodIcon(String method) {
    switch (method) {
      case 'kuraimi':
        return Iconsax.bank;
      case 'one_cash':
      case 'mfloos':
      case 'floosak':
      case 'jaib':
      case 'jawali':
        return Iconsax.wallet_3;
      case 'exchange_transfer':
        return Iconsax.card_send;
      case 'card':
        return Iconsax.card;
      case 'apple_pay':
        return Iconsax.mobile;
      case 'cash':
      default:
        return Iconsax.money;
    }
  }

  String _methodLabel(BuildContext context, String method) {
    final account = _findAccount(method);
    if (account != null) {
      return account.localizedName(context.localeCode);
    }
    final l10n = context.l10n;
    switch (method) {
      case 'kuraimi':
        return l10n.kuraimi;
      case 'one_cash':
        return l10n.oneCash;
      case 'mfloos':
        return l10n.mfloos;
      case 'floosak':
        return l10n.floosak;
      case 'jaib':
        return l10n.jaib;
      case 'jawali':
        return context.localeCode == 'ar' ? 'محفظة جوالي' : 'Jawali Wallet';
      case 'exchange_transfer':
        return l10n.exchangeTransfer;
      case 'card':
        return l10n.creditCard;
      case 'apple_pay':
        return l10n.applePay;
      case 'mada':
        return l10n.mada;
      case 'cash':
      default:
        return l10n.cashOnDelivery;
    }
  }

  String? _methodAccountInfo(BuildContext context, String method) {
    final account = _findAccount(method);
    if (account != null && !account.isCashOnDelivery) {
      final parts = <String>[];
      if (account.accountName != null && account.accountName!.isNotEmpty) {
        parts.add(account.accountName!);
      }
      if (account.accountNumber != null &&
          account.accountNumber!.isNotEmpty) {
        parts.add(account.accountNumber!);
      }
      final instr = account.localizedInstructions(context.localeCode);
      if (instr != null && instr.isNotEmpty) {
        parts.add(instr);
      }
      if (parts.isNotEmpty) return parts.join('\n');
    }

    final l10n = context.l10n;
    switch (method) {
      case 'kuraimi':
        return l10n.kuraimiAccountInfo;
      case 'one_cash':
        return l10n.oneCashAccountInfo;
      case 'mfloos':
        return l10n.mfloosAccountInfo;
      case 'exchange_transfer':
        return l10n.exchangeTransferInfo;
      default:
        return null;
    }
  }

  void _showPaymentPicker(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final methods = _effectiveMethodCodes;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.pagePadding(context),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.selectPaymentMethod,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              ...methods.map(
                (method) => ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  leading: Icon(_methodIcon(method), color: palette.primary),
                  title: Text(_methodLabel(context, method)),
                  trailing: selectedMethod == method
                      ? Icon(Iconsax.tick_circle5, color: palette.primary)
                      : null,
                  onTap: () {
                    onMethodChanged?.call(method);
                    Navigator.of(sheetContext).pop();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final accountInfo = _methodAccountInfo(context, selectedMethod);
    final selectedAccount = _findAccount(selectedMethod);
    final copyValue = (selectedAccount?.accountNumber != null &&
            selectedAccount!.accountNumber!.isNotEmpty)
        ? selectedAccount.accountNumber!
        : (accountInfo ?? '');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          sectionHeadingModel: SectionHeadingModel(
            title: l10n.paymentMethod,
            actionButtonOnPressed: () => _showPaymentPicker(context),
            showActionButton: true,
            actionButtonTitle: l10n.change,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Container(
              width: 44,
              height: 36,
              decoration: BoxDecoration(
                color: palette.primarySoft,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(
                _methodIcon(selectedMethod),
                color: palette.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                _methodLabel(context, selectedMethod),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        if (accountInfo != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: palette.surfaceSecondary,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: palette.border),
            ),
            child: Row(
              children: [
                Icon(Iconsax.info_circle, size: 18, color: palette.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    accountInfo,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                IconButton(
                  icon: const Icon(Iconsax.copy, size: 18),
                  tooltip: 'نسخ',
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: copyValue));
                    THelperFunctions.showSnackBar(
                      context: context,
                      message: 'تم نسخ بيانات الحساب',
                      type: SnackBarType.success,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
