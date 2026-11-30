import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/view_models/cart_counter_icon_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/cart_counter_icon.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/yemeni_patterns.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/chat/presentation/views/chat_view.dart';
import 'package:t_store/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:t_store/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:t_store/features/notifications/presentation/views/notifications_view.dart';
import 'package:t_store/features/shop/presentation/views/cart_view.dart';

/// Authentic Yemeni E-Commerce Header AppBar combining Brand Identity,
/// Welcome Greeting, Notifications badge, and persistent Shopping Cart.
class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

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
    final unreadCount = _unreadNotifications(context);

    return CustomAppBar(
      appBarModel: AppBarModel(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const YemeniBrandLogo(size: 24, isLight: true, showText: false),
                const SizedBox(width: 6),
                Text(
                  l10n.appName,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ],
            ),
            BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                final String subtitle;
                if (state is AuthGuest) {
                  subtitle = l10n.guestUser;
                } else if (state is AuthAuthenticated) {
                  subtitle =
                      (state.user.fullName != null &&
                              state.user.fullName!.isNotEmpty)
                          ? state.user.fullName!
                          : state.user.email;
                } else {
                  subtitle = l10n.welcomeBack;
                }
                return Text(
                  subtitle,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.white.withValues(alpha: 0.85),
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                );
              },
            ),
          ],
        ),
        actions: [
          // Live Chat Support
          IconButton(
            tooltip: l10n.liveChatSupport,
            icon: const Icon(Iconsax.messages_2, color: AppColors.white),
            onPressed: () {
              THelperFunctions.navigateToScreen(context, const ChatView());
            },
          ),
          // Notifications with badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                tooltip: 'الإشعارات',
                icon: const Icon(Iconsax.notification, color: AppColors.white),
                onPressed: () {
                  THelperFunctions.navigateToScreen(
                    context,
                    const NotificationsView(),
                  );
                },
              ),
              if (unreadCount > 0)
                PositionedDirectional(
                  top: 8,
                  end: 8,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 14,
                      minHeight: 14,
                    ),
                    child: Center(
                      child: Text(
                        unreadCount > 9 ? '9+' : '$unreadCount',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          // Persistent Cart Counter
          CartCounterIcon(
            cartCounterIconModel: CartCounterIconModel(
              color: AppColors.white,
              onPressed: () {
                THelperFunctions.navigateToScreen(context, const CartView());
              },
            ),
          ),
        ],
      ),
    );
  }
}
