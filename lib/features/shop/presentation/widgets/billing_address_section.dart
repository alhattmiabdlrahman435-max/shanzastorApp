import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/features/personalization/domain/entities/address_entity.dart';

class BillingAddressSection extends StatelessWidget {
  const BillingAddressSection({
    super.key,
    this.selectedAddress,
    this.addresses = const [],
    this.onAddressSelected,
    this.onAddAddress,
  });

  final AddressEntity? selectedAddress;
  final List<AddressEntity> addresses;
  final ValueChanged<AddressEntity>? onAddressSelected;
  final VoidCallback? onAddAddress;

  String _formatAddress(AddressEntity address) {
    final parts = [
      address.addressLine1,
      if (address.addressLine2 != null &&
          address.addressLine2!.trim().isNotEmpty)
        address.addressLine2!,
      address.city,
      if (address.state != null && address.state!.trim().isNotEmpty)
        address.state!,
      address.country,
    ];
    return parts.join('، ');
  }

  void _showAddressPicker(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    if (addresses.isEmpty) {
      onAddAddress?.call();
      return;
    }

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
                l10n.shippingAddress,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              ...addresses.map(
                (addr) => ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  leading: Icon(Iconsax.location, color: palette.primary),
                  title: Text(addr.fullName),
                  subtitle: Text(_formatAddress(addr)),
                  trailing: selectedAddress?.id == addr.id
                      ? Icon(Iconsax.tick_circle5, color: palette.primary)
                      : null,
                  onTap: () {
                    onAddressSelected?.call(addr);
                    Navigator.of(sheetContext).pop();
                  },
                ),
              ),
              if (onAddAddress != null) ...[
                const SizedBox(height: AppSpacing.md),
                AppButton.secondary(
                  icon: Iconsax.add,
                  label: l10n.addNewAddressTitle,
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    onAddAddress?.call();
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final address = selectedAddress;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          sectionHeadingModel: SectionHeadingModel(
            title: l10n.shippingAddress,
            actionButtonOnPressed: () => _showAddressPicker(context),
            showActionButton: true,
            actionButtonTitle: address == null
                ? l10n.addNewAddressTitle
                : l10n.change,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        if (address == null)
          AppButton.text(
            icon: Iconsax.location_add,
            label: l10n.noAddressSelected,
            onPressed: onAddAddress,
          )
        else ...[
          Text(
            address.fullName,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Icon(Iconsax.call, size: 16, color: palette.textSecondary),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  address.phone,
                  textDirection: TextDirection.ltr,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: palette.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Iconsax.location, size: 16, color: palette.textSecondary),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  _formatAddress(address),
                  softWrap: true,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: palette.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
