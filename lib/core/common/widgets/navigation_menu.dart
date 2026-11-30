import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/cubits/navigation_menu_cubit/navigation_menu_cubit.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_tab_bar.dart';
import 'package:t_store/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:t_store/features/notifications/presentation/cubit/notifications_state.dart';

/// Unified bottom navigation shell preserving each tab's state via [IndexedStack]
/// with lazy tab activation and presenting an Apple HIG floating Liquid Glass [AppTabBar].
class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  int _unreadNotifications(BuildContext context) {
    try {
      final state = context.watch<NotificationsCubit>().state;
      if (state is NotificationsLoaded) {
        return state.unreadCount;
      }
    } catch (_) {}
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final unreadCount = _unreadNotifications(context);

    return BlocBuilder<NavigationMenuCubit, NavigationMenuState>(
      builder: (context, state) {
        final cubit = context.read<NavigationMenuCubit>();
        final selectedIndex = cubit.selectedIndex;

        return Scaffold(
          extendBody: true,
          backgroundColor: palette.background,
          bottomNavigationBar: AppTabBar(
            selectedIndex: selectedIndex,
            onSelected: cubit.changeIndex,
            items: [
              AppTabBarItem(
                icon: Iconsax.home_1,
                selectedIcon: Iconsax.home_15,
                label: l10n.navHome,
              ),
              AppTabBarItem(
                icon: Iconsax.category,
                selectedIcon: Iconsax.category5,
                label: l10n.navCategories,
              ),
              AppTabBarItem(
                icon: Iconsax.heart,
                selectedIcon: Iconsax.heart5,
                label: l10n.navWishlist,
              ),
              AppTabBarItem(
                icon: CupertinoIcons.bag,
                selectedIcon: CupertinoIcons.bag_fill,
                label: l10n.navOrders,
              ),
              AppTabBarItem(
                icon: CupertinoIcons.person,
                selectedIcon: CupertinoIcons.person_fill,
                label: l10n.navProfile,
                badgeCount: unreadCount,
              ),
            ],
          ),
          body: IndexedStack(
            index: selectedIndex,
            children: List.generate(
              cubit.screensList.length,
              (i) => cubit.isScreenLoaded(i)
                  ? cubit.screensList[i]
                  : const SizedBox.shrink(),
            ),
          ),
        );
      },
    );
  }
}
