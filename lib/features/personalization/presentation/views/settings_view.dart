import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/widgets/primary_header_container.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/theme/theme_cubit.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_confirmation_dialog.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';
import 'package:t_store/features/chat/presentation/views/chat_view.dart';
import 'package:t_store/features/notifications/presentation/views/notifications_view.dart';
import 'package:t_store/features/personalization/presentation/view_models/settings_menu_tile_model.dart';
import 'package:t_store/features/personalization/presentation/views/user_addresses_view.dart';
import 'package:t_store/features/personalization/presentation/widgets/account_settings_section.dart';
import 'package:t_store/features/personalization/presentation/widgets/app_settings_section.dart';
import 'package:t_store/features/personalization/presentation/widgets/legal_and_policies_section.dart';
import 'package:t_store/features/personalization/presentation/widgets/settings_view_header_section.dart';
import 'package:t_store/features/shop/presentation/cubit/banners_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:t_store/features/shop/presentation/views/cart_view.dart';
import 'package:t_store/features/shop/presentation/views/orders_view.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool _geolocation = true;
  bool _safeMode = false;
  bool _hdImageQuality = true;

  void _syncStoreData(BuildContext context) {
    try {
      context.read<CategoriesCubit>().getCategories();
      context.read<BrandsCubit>().getBrands();
      context.read<BannersCubit>().getBanners();
      context.read<ProductsCubit>().getProducts(refresh: true);
      THelperFunctions.showSnackBar(
        context: context,
        message: context.l10n.done,
        type: SnackBarType.success,
      );
    } catch (_) {}
  }

  void _showComingSoon(BuildContext context) {
    THelperFunctions.showSnackBar(
      context: context,
      message: context.l10n.comingSoonMessage,
      type: SnackBarType.info,
    );
  }

  Future<void> _handleAuthAction(BuildContext context, bool isGuest) async {
    final l10n = context.l10n;
    if (!isGuest) {
      final confirmed = await AppConfirmationDialog.show(
        context: context,
        title: l10n.logoutConfirmTitle,
        message: l10n.logoutConfirmMessage,
        confirmLabel: l10n.logout,
        isDestructive: true,
        icon: Iconsax.logout,
      );
      if (!confirmed || !context.mounted) return;
    }

    await context.read<AuthCubit>().signOut();
    if (context.mounted) {
      THelperFunctions.navigateReplacementToScreen(context, const LoginView());
    }
  }

  ThemeCubit? _maybeThemeCubit(BuildContext context) {
    try {
      return context.watch<ThemeCubit>();
    } catch (_) {
      return null;
    }
  }

  void _showThemePicker(BuildContext context, ThemeCubit themeCubit) {
    final l10n = context.l10n;
    final palette = context.palette;
    final current = themeCubit.state;

    final options = <(ThemeMode mode, String label, IconData icon)>[
      (ThemeMode.system, l10n.themeSystem, Iconsax.mobile),
      (ThemeMode.light, l10n.themeLight, Iconsax.sun_1),
      (ThemeMode.dark, l10n.themeDark, Iconsax.moon),
    ];

    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: AppSpacing.pagePadding(context),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.appearance,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              ...options.map(
                (entry) => ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  leading: Icon(entry.$3, color: palette.primary),
                  title: Text(entry.$2),
                  trailing: current == entry.$1
                      ? Icon(Iconsax.tick_circle5, color: palette.primary)
                      : null,
                  onTap: () {
                    themeCubit.setThemeMode(entry.$1);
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
    final l10n = context.l10n;
    final themeCubit = _maybeThemeCubit(context);

    final List<SettingsMenuTileModel> appSettingsTiles = [
      if (themeCubit != null)
        SettingsMenuTileModel(
          onTap: () => _showThemePicker(context, themeCubit),
          title: l10n.appearance,
          subtitle: switch (themeCubit.state) {
            ThemeMode.light => l10n.themeLight,
            ThemeMode.dark => l10n.themeDark,
            ThemeMode.system => l10n.themeSystem,
          },
          leading: Iconsax.colorfilter,
        ),
      SettingsMenuTileModel(
        onTap: () => _syncStoreData(context),
        title: l10n.uploadData,
        subtitle: l10n.uploadDataSubtitle,
        leading: Iconsax.refresh,
      ),
      SettingsMenuTileModel(
        onTap: () => setState(() => _geolocation = !_geolocation),
        title: l10n.geolocation,
        subtitle: l10n.geolocationSubtitle,
        leading: Iconsax.location,
        trailing: Switch(
          value: _geolocation,
          onChanged: (value) => setState(() => _geolocation = value),
        ),
      ),
      SettingsMenuTileModel(
        onTap: () => setState(() => _safeMode = !_safeMode),
        title: l10n.safeMode,
        subtitle: l10n.safeModeSubtitle,
        leading: Iconsax.security_user,
        trailing: Switch(
          value: _safeMode,
          onChanged: (value) => setState(() => _safeMode = value),
        ),
      ),
      SettingsMenuTileModel(
        onTap: () => setState(() => _hdImageQuality = !_hdImageQuality),
        title: l10n.hdImageQuality,
        subtitle: l10n.hdImageQualitySubtitle,
        leading: Iconsax.image,
        trailing: Switch(
          value: _hdImageQuality,
          onChanged: (value) => setState(() => _hdImageQuality = value),
        ),
      ),
    ];

    final List<SettingsMenuTileModel> accountSettingsTiles = [
      SettingsMenuTileModel(
        onTap: () => THelperFunctions.navigateToScreen(
          context,
          const UserAddressesView(),
        ),
        title: l10n.myAddresses,
        subtitle: l10n.myAddressesSubtitle,
        leading: Iconsax.safe_home,
      ),
      SettingsMenuTileModel(
        onTap: () =>
            THelperFunctions.navigateToScreen(context, const CartView()),
        title: l10n.myCart,
        subtitle: l10n.myCartSubtitle,
        leading: Iconsax.shopping_cart,
      ),
      SettingsMenuTileModel(
        onTap: () =>
            THelperFunctions.navigateToScreen(context, const OrdersView()),
        title: l10n.myOrders,
        subtitle: l10n.myOrdersSubtitle,
        leading: Iconsax.bag_2,
      ),
      SettingsMenuTileModel(
        onTap: () => THelperFunctions.navigateToScreen(
          context,
          const NotificationsView(),
        ),
        title: l10n.notifications,
        subtitle: l10n.notificationsSubtitle,
        leading: Iconsax.notification,
      ),
      SettingsMenuTileModel(
        onTap: () => THelperFunctions.navigateToScreen(
          context,
          const ChatView(),
        ),
        title: l10n.liveChatSupport,
        subtitle: l10n.liveChatSubtitle,
        leading: Iconsax.messages_2,
      ),
      SettingsMenuTileModel(
        onTap: () => _showComingSoon(context),
        title: l10n.bankAccount,
        subtitle: l10n.bankAccountSubtitle,
        leading: Iconsax.bank,
      ),
      SettingsMenuTileModel(
        onTap: () => _showComingSoon(context),
        title: l10n.myCoupons,
        subtitle: l10n.myCouponsSubtitle,
        leading: Iconsax.discount_shape,
      ),
    ];

    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return AppScaffold(
      safeAreaTop: false,
      safeAreaBottom: false,
      dismissKeyboardOnTap: false,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const PrimaryHeaderContainer(
              child: SafeArea(
                bottom: false,
                child: SettingsViewHeaderSection(),
              ),
            ),
            Padding(
              padding: AppSpacing.pagePadding(context),
              child: Column(
                children: [
                  AccountSettingsSection(
                    accountSettingsTiles: accountSettingsTiles,
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  AppSettingsSection(appSettingsTiles: appSettingsTiles),
                  const SizedBox(height: AppSpacing.sectionGap),
                  const LegalAndPoliciesSection(),
                  const SizedBox(height: AppSpacing.sectionGap),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, authState) {
                      final isGuest = authState is AuthGuest ||
                          authState is AuthUnauthenticated;
                      if (isGuest) {
                        return AppButton.primary(
                          label: l10n.signInOrCreateAccount,
                          icon: context.isRtl
                              ? Iconsax.arrow_left
                              : Iconsax.arrow_right_3,
                          onPressed: () => _handleAuthAction(context, true),
                        );
                      }
                      return AppButton.danger(
                        label: l10n.logout,
                        icon: Iconsax.logout,
                        onPressed: () => _handleAuthAction(context, false),
                      );
                    },
                  ),
                  SizedBox(height: AppSpacing.xxxl + bottomInset),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
