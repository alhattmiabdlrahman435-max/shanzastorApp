import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/orders/presentation/cubit/orders_cubit.dart';
import 'package:t_store/features/orders/presentation/cubit/orders_state.dart';
import 'package:t_store/features/shop/presentation/widgets/orders_list.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key, this.showBack = true});

  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AppScaffold(
      dismissKeyboardOnTap: false,
      appBar: CustomAppBar(
        appBarModel: AppBarModel(
          hasArrowBack: showBack,
          title: Text(
            l10n.ordersTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, authState) {
          if (authState is AuthGuest || authState is AuthUnauthenticated) {
            return EmptyStateWidget.guest(
              context: context,
              subtitle: l10n.guestOrdersPrompt,
              icon: Iconsax.box,
            );
          }

          return BlocProvider<OrdersCubit>(
            create: (_) => sl<OrdersCubit>()..getOrders(),
            child: BlocConsumer<OrdersCubit, OrdersState>(
              listener: (context, state) {
                if (state is OrderCancelled) {
                  THelperFunctions.showSnackBar(
                    context: context,
                    message: l10n.orderCancelled,
                    type: SnackBarType.success,
                  );
                } else if (state is OrdersError) {
                  THelperFunctions.showSnackBar(
                    context: context,
                    message: state.message,
                    type: SnackBarType.error,
                  );
                }
              },
              builder: (context, state) {
                if (state is OrdersLoading || state is OrderCancelling) {
                  return const AppLoadingState();
                }

                if (state is OrdersError) {
                  return AppErrorState(
                    message: state.message,
                    onRetry: () => context.read<OrdersCubit>().getOrders(),
                  );
                }

                if (state is OrdersLoaded) {
                  if (state.orders.isEmpty) {
                    return EmptyStateWidget(
                      icon: Iconsax.box,
                      title: l10n.ordersEmpty,
                      subtitle: l10n.ordersEmptySubtitle,
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () => context.read<OrdersCubit>().getOrders(),
                    child: Padding(
                      padding: AppSpacing.pagePadding(context),
                      child: OrdersList(
                        orders: state.orders,
                        onCancelOrder: (orderId) =>
                            context.read<OrdersCubit>().cancelOrder(orderId),
                      ),
                    ),
                  );
                }

                return const AppLoadingState();
              },
            ),
          );
        },
      ),
    );
  }
}
