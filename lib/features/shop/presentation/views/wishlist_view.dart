import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/view_models/grid_layout_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/common/widgets/product_shimmer.dart';
import 'package:t_store/core/common/widgets/vertical_product_card.dart';
import 'package:t_store/core/cubits/navigation_menu_cubit/navigation_menu_cubit.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/auth/presentation/widgets/grid_layout.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_state.dart';

class WishlistView extends StatefulWidget {
  const WishlistView({super.key});

  @override
  State<WishlistView> createState() => _WishlistViewState();
}

class _WishlistViewState extends State<WishlistView> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthCubit>().state;
    if (authState is AuthAuthenticated) {
      context.read<WishlistCubit>().getWishlist();
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    final basePadding = AppSpacing.pagePadding(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return AppScaffold(
      safeAreaBottom: false,
      dismissKeyboardOnTap: false,
      appBar: CustomAppBar(
        appBarModel: AppBarModel(
          actions: [
            AppIconButton(
              icon: Iconsax.add,
              tooltip: l10n.browseStore,
              iconColor: palette.textPrimary,
              onPressed: () =>
                  context.read<NavigationMenuCubit>().changeIndex(1),
            ),
          ],
          title: Text(
            l10n.wishlistTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, authState) {
          if (authState is AuthGuest || authState is AuthUnauthenticated) {
            return SafeArea(
              top: false,
              child: EmptyStateWidget.guest(
                context: context,
                subtitle: l10n.guestWishlistPrompt,
                icon: Iconsax.heart,
              ),
            );
          }

          return BlocBuilder<WishlistCubit, WishlistState>(
            builder: (context, state) {
              if (state is WishlistLoading) {
                return SafeArea(
                  top: false,
                  child: Padding(
                    padding: basePadding,
                    child: const ProductShimmer(),
                  ),
                );
              }

              if (state is WishlistError) {
                return SafeArea(
                  top: false,
                  child: AppErrorState(
                    title: l10n.wishlistTitle,
                    message: state.message,
                    onRetry: () => context.read<WishlistCubit>().getWishlist(),
                  ),
                );
              }

              final items = state is WishlistLoaded
                  ? state.items.where((e) => e.product != null).toList()
                  : const [];

              if (items.isEmpty) {
                return SafeArea(
                  top: false,
                  child: EmptyStateWidget(
                    icon: Iconsax.heart,
                    title: l10n.wishlistEmpty,
                    subtitle: l10n.wishlistEmptySubtitle,
                    actionLabel: l10n.browseStore,
                    onAction: () =>
                        context.read<NavigationMenuCubit>().changeIndex(1),
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () => context.read<WishlistCubit>().getWishlist(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: basePadding.copyWith(
                    bottom: basePadding.bottom + bottomInset,
                  ),
                  child: GridLayout(
                    gridLayoutModel: GridLayoutModel(
                      itemCount: items.length,
                      mainAxisExtent: 292,
                      itemBuilder: (context, index) =>
                          VerticalProductCard(product: items[index].product!),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
