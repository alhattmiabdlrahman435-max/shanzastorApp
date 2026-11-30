import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_state.dart';
import 'package:t_store/features/shop/presentation/views/checkout_view.dart';
import 'package:t_store/features/shop/presentation/widgets/cart_items_list.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthCubit>().state;
    if (authState is AuthAuthenticated) {
      context.read<CartCubit>().getCartItems();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;

    return AppScaffold(
      dismissKeyboardOnTap: false,
      appBar: CustomAppBar(
        appBarModel: AppBarModel(
          title: Text(
            l10n.cartTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          hasArrowBack: true,
        ),
      ),
      bottomNavigationBar: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, authState) {
          if (authState is! AuthAuthenticated) {
            return const SizedBox.shrink();
          }
          return BlocBuilder<CartCubit, CartState>(
            builder: (context, cartState) {
              final cartCubit = context.read<CartCubit>();
              final items = cartState is CartLoaded
                  ? cartState.items
                  : cartCubit.items;

              if (items.isEmpty) {
                return const SizedBox.shrink();
              }

              final totalPrice = items.fold(0.0, (sum, item) => sum + item.totalPrice);
              final formattedTotal = TFormatter.formatCurrency(
                totalPrice,
                locale: context.localeCode,
                symbol: l10n.currencySymbol,
              );

              return Container(
                decoration: BoxDecoration(
                  color: palette.surface,
                  border: Border(top: BorderSide(color: palette.border)),
                ),
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: AppSpacing.pagePadding(context),
                    child: AppButton.primary(
                      label: l10n.checkoutWithAmount(formattedTotal),
                      onPressed: () {
                        THelperFunctions.navigateToScreen(
                          context,
                          const CheckoutView(),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, authState) {
          if (authState is AuthGuest || authState is AuthUnauthenticated) {
            return EmptyStateWidget.guest(
              context: context,
              subtitle: l10n.guestCartPrompt,
              icon: Iconsax.shopping_cart,
            );
          }

          return BlocConsumer<CartCubit, CartState>(
            listener: (context, state) {
              if (state is CartError) {
                THelperFunctions.showSnackBar(
                  context: context,
                  message: state.message,
                  type: SnackBarType.error,
                );
              }
            },
            builder: (context, state) {
              final cartCubit = context.read<CartCubit>();
              final currentItems = state is CartLoaded
                  ? state.items
                  : cartCubit.items;

              if (state is CartLoading && currentItems.isEmpty) {
                return const AppLoadingState();
              }

              if (state is CartInitial && currentItems.isEmpty) {
                return const AppLoadingState();
              }

              if (state is CartError && currentItems.isEmpty) {
                return AppErrorState(
                  message: state.message,
                  onRetry: () => cartCubit.getCartItems(),
                );
              }

              if (currentItems.isEmpty) {
                return EmptyStateWidget(
                  icon: Iconsax.shopping_cart,
                  title: l10n.cartEmpty,
                  subtitle: l10n.cartEmptySubtitle,
                  actionLabel: l10n.browseStore,
                  onAction: () => Navigator.of(context).maybePop(),
                );
              }

              return RefreshIndicator(
                onRefresh: () => cartCubit.getCartItems(isRefresh: true),
                child: Padding(
                  padding: AppSpacing.pagePadding(context),
                  child: CartItemsList(items: currentItems),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
