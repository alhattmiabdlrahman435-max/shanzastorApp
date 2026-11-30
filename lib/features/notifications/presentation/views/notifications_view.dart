import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/notifications/domain/entities/notification_entity.dart';
import 'package:t_store/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:t_store/features/notifications/presentation/cubit/notifications_state.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  IconData _iconForType(NotificationType type) {
    switch (type) {
      case NotificationType.order:
        return Iconsax.box;
      case NotificationType.promotion:
        return Iconsax.discount_shape;
      case NotificationType.chat:
        return Iconsax.message;
      case NotificationType.system:
        return Iconsax.notification;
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
          hasArrowBack: true,
          title: Text(
            l10n.notifications,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, authState) {
          if (authState is AuthGuest || authState is AuthUnauthenticated) {
            return EmptyStateWidget.guest(
              context: context,
              subtitle: l10n.guestProfilePrompt,
              icon: Iconsax.notification,
            );
          }

          return BlocProvider<NotificationsCubit>(
            create: (_) => sl<NotificationsCubit>()..getNotifications(),
            child: BlocBuilder<NotificationsCubit, NotificationsState>(
              builder: (context, state) {
                if (state is NotificationsLoading ||
                    state is NotificationsInitial) {
                  return const AppLoadingState();
                }

                if (state is NotificationsError) {
                  return AppErrorState(
                    message: state.message,
                    onRetry: () => context
                        .read<NotificationsCubit>()
                        .getNotifications(refresh: true),
                  );
                }

                if (state is NotificationsLoaded) {
                  if (state.notifications.isEmpty) {
                    return EmptyStateWidget(
                      icon: Iconsax.notification,
                      title: l10n.notificationsEmpty,
                    );
                  }

                  return Column(
                    children: [
                      if (state.unreadCount > 0)
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.horizontalFor(context),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: AppButton.text(
                              label: l10n.markAllRead,
                              onPressed: () => context
                                  .read<NotificationsCubit>()
                                  .markAllAsRead(),
                            ),
                          ),
                        ),
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: () => context
                              .read<NotificationsCubit>()
                              .getNotifications(refresh: true),
                          child: ListView.separated(
                            padding: AppSpacing.pagePadding(context),
                            itemCount: state.notifications.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: AppSpacing.md),
                            itemBuilder: (context, index) {
                              final item = state.notifications[index];
                              return AppCard(
                                backgroundColor: item.isRead
                                    ? palette.surface
                                    : palette.primarySoft,
                                borderColor: item.isRead
                                    ? palette.border
                                    : palette.primary.withValues(alpha: 0.35),
                                onTap: () {
                                  if (!item.isRead) {
                                    context
                                        .read<NotificationsCubit>()
                                        .markAsRead(item.id);
                                  }
                                },
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: palette.primarySoft,
                                      child: Icon(
                                        _iconForType(item.type),
                                        color: palette.primary,
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.md),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  item.title,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .titleSmall
                                                      ?.copyWith(
                                                        fontWeight: item.isRead
                                                            ? FontWeight.w500
                                                            : FontWeight.w700,
                                                      ),
                                                ),
                                              ),
                                              if (!item.isRead) ...[
                                                const SizedBox(
                                                  width: AppSpacing.sm,
                                                ),
                                                Container(
                                                  width: 8,
                                                  height: 8,
                                                  decoration: BoxDecoration(
                                                    color: palette.primary,
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                          const SizedBox(height: AppSpacing.xs),
                                          Text(
                                            item.body,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  color: palette.textSecondary,
                                                ),
                                          ),
                                          const SizedBox(height: AppSpacing.sm),
                                          Text(
                                            TFormatter.formatShortDate(
                                              item.createdAt,
                                              locale: context.localeCode,
                                            ),
                                            style: Theme.of(
                                              context,
                                            ).textTheme.labelMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          );
        },
      ),
    );
  }
}
