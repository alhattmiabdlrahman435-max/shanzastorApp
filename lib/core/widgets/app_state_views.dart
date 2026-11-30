import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/network/network_connectivity_service.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_card.dart';

/// Unified centered loading indicator with optional descriptive label.
class AppLoadingState extends StatelessWidget {
  const AppLoadingState({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final label = message ?? context.l10n.loading;

    return Semantics(
      label: label,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator.adaptive(
                valueColor: AlwaysStoppedAnimation<Color>(palette.primary),
              ),
              if (message != null && message!.trim().isNotEmpty) ...[
                const SizedBox(height: AppSpacing.lg),
                Text(
                  message!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: palette.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Unified error state card with semantic error/offline tint and retry action.
class AppErrorState extends StatelessWidget {
  const AppErrorState({
    super.key,
    required this.message,
    this.title,
    this.onRetry,
    this.retryLabel,
    this.icon,
    this.isOffline,
  });

  final String message;
  final String? title;
  final VoidCallback? onRetry;
  final String? retryLabel;
  final IconData? icon;
  final bool? isOffline;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    final lowerMsg = message.toLowerCase();
    final bool offline = isOffline ??
        (!NetworkConnectivityService.instance.isConnected ||
            message.contains('الإنترنت') ||
            message.contains('اتصال') ||
            message.contains('الشبكة') ||
            lowerMsg.contains('socketexception') ||
            lowerMsg.contains('clientexception') ||
            lowerMsg.contains('failed host lookup') ||
            lowerMsg.contains('network is unreachable') ||
            lowerMsg.contains('errno = 8') ||
            lowerMsg.contains('nodename nor servname'));

    final resolvedTitle =
        title ?? (offline ? 'غير متصل بالإنترنت' : l10n.errorTitle);
    final resolvedIcon =
        icon ?? (offline ? Iconsax.wifi_square : Iconsax.warning_2);
    final iconBgColor = offline ? palette.warningSoft : palette.errorSoft;
    final iconColor = offline ? palette.warning : palette.error;

    // Sanitize any raw technical errors that might leak to the UI
    final resolvedMessage = (lowerMsg.contains('socketexception') ||
            lowerMsg.contains('clientexception') ||
            lowerMsg.contains('failed host lookup') ||
            lowerMsg.contains('nodename nor servname'))
        ? 'تعذر الاتصال بالخادم. يرجى التحقق من اتصالك بالإنترنت والمحاولة مجدداً'
        : message;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(resolvedIcon, size: 36, color: iconColor),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                resolvedTitle,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                resolvedMessage,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: palette.textSecondary),
                textAlign: TextAlign.center,
              ),
              if (onRetry != null) ...[
                const SizedBox(height: AppSpacing.xxl),
                AppButton.primary(
                  label: retryLabel ?? l10n.retry,
                  onPressed: () {
                    NetworkConnectivityService.instance.checkConnectivity();
                    onRetry?.call();
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Unified empty state view using centralized [AppCard] and [AppButton].
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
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

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: palette.primarySoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 40, color: palette.primary),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              if (subtitle.trim().isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: palette.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: AppSpacing.xxl),
                AppButton.primary(label: actionLabel!, onPressed: onAction),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
