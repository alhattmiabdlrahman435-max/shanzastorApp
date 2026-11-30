import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_confirmation_dialog.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/personalization/domain/entities/address_entity.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_cubit.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_state.dart';
import 'package:t_store/features/personalization/presentation/view_models/single_address_model.dart';
import 'package:t_store/features/personalization/presentation/views/add_new_addresses_view.dart';
import 'package:t_store/features/personalization/presentation/widgets/single_address.dart';

class UserAddressesView extends StatelessWidget {
  const UserAddressesView({super.key});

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

  Future<void> _openAddAddress(
    BuildContext context,
    AddressesCubit cubit,
  ) async {
    final added = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(builder: (_) => const AddNewAddressesView()),
    );
    if (added == true && context.mounted) {
      await cubit.getAddresses();
    }
  }

  Future<void> _confirmDeleteAddress(
    BuildContext context,
    AddressesCubit cubit,
    String addressId,
  ) async {
    final l10n = context.l10n;
    final confirmed = await AppConfirmationDialog.show(
      context: context,
      title: l10n.deleteAddressConfirmTitle,
      message: l10n.deleteAddressConfirmMessage,
      confirmLabel: l10n.yes,
      isDestructive: true,
      icon: Iconsax.trash,
    );
    if (confirmed && context.mounted) {
      await cubit.deleteAddress(addressId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;

    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, authState) {
        if (authState is AuthGuest || authState is AuthUnauthenticated) {
          return AppScaffold(
            dismissKeyboardOnTap: false,
            appBar: CustomAppBar(
              appBarModel: AppBarModel(
                hasArrowBack: true,
                title: Text(
                  l10n.addressesTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
            body: EmptyStateWidget.guest(
              context: context,
              subtitle: l10n.guestAddressesPrompt,
              icon: Iconsax.location,
            ),
          );
        }

        return BlocProvider<AddressesCubit>(
          create: (_) => sl<AddressesCubit>()..getAddresses(),
          child: Builder(
            builder: (innerContext) => AppScaffold(
              dismissKeyboardOnTap: false,
              floatingActionButton: FloatingActionButton(
                tooltip: l10n.addNewAddressTitle,
                backgroundColor: palette.primary,
                foregroundColor: AppColors.white,
                onPressed: () => _openAddAddress(
                  innerContext,
                  innerContext.read<AddressesCubit>(),
                ),
                child: const Icon(Iconsax.add),
              ),
              appBar: CustomAppBar(
                appBarModel: AppBarModel(
                  hasArrowBack: true,
                  title: Text(
                    l10n.addressesTitle,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
              ),
              body: BlocConsumer<AddressesCubit, AddressesState>(
                listener: (context, state) {
                  if (state is AddressDeleted) {
                    THelperFunctions.showSnackBar(
                      context: context,
                      message: l10n.addressDeletedSuccess,
                      type: SnackBarType.success,
                    );
                  } else if (state is AddressesError) {
                    THelperFunctions.showSnackBar(
                      context: context,
                      message: state.message,
                      type: SnackBarType.error,
                    );
                  }
                },
                builder: (context, state) {
                  if (state is AddressesLoading) {
                    return const AppLoadingState();
                  }

                  if (state is AddressesError) {
                    return AppErrorState(
                      message: state.message,
                      onRetry: () =>
                          context.read<AddressesCubit>().getAddresses(),
                    );
                  }

                  if (state is AddressesLoaded) {
                    if (state.addresses.isEmpty) {
                      return EmptyStateWidget(
                        icon: Iconsax.location,
                        title: l10n.addressesEmpty,
                        subtitle: l10n.addressesEmptySubtitle,
                        actionLabel: l10n.addNewAddressTitle,
                        onAction: () => _openAddAddress(
                          context,
                          context.read<AddressesCubit>(),
                        ),
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: () =>
                          context.read<AddressesCubit>().getAddresses(),
                      child: ListView.separated(
                        padding: AppSpacing.pagePadding(context),
                        itemCount: state.addresses.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.md),
                        itemBuilder: (context, index) {
                          final addr = state.addresses[index];
                          final cubit = context.read<AddressesCubit>();
                          return SingleAddress(
                            singleAddressModel: SingleAddressModel(
                              name: addr.fullName,
                              phoneNumber: addr.phone,
                              address: _formatAddress(addr),
                              isSelected: addr.isDefault,
                              onDelete: () => _confirmDeleteAddress(
                                context,
                                cubit,
                                addr.id,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }

                  return const AppLoadingState();
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
