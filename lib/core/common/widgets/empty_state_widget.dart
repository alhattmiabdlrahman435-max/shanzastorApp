import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';

/// Backward-compatible empty state widget delegating to [AppEmptyState].
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle = '',
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  factory EmptyStateWidget.guest({
    Key? key,
    required BuildContext context,
    required String subtitle,
    IconData icon = Iconsax.user,
  }) {
    return EmptyStateWidget(
      key: key,
      icon: icon,
      title: context.l10n.guestActionRequiredTitle,
      subtitle: subtitle,
      actionLabel: context.l10n.signIn,
      onAction: () async {
        await context.read<AuthCubit>().signOut();
        if (context.mounted) {
          THelperFunctions.navigateReplacementToScreen(
            context,
            const LoginView(),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      icon: icon,
      title: title,
      subtitle: subtitle,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }
}
