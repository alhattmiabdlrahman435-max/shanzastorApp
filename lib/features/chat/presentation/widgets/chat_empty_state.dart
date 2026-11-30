import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_shadows.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/theme/yemeni_patterns.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/utils/helpers/whatsapp_helper.dart';
import 'package:t_store/core/widgets/apple_button.dart';

/// Friendly, welcoming empty state for Support Chat with quick suggestions and
/// one-tap WhatsApp escalation.
class ChatEmptyState extends StatelessWidget {
  const ChatEmptyState({
    super.key,
    required this.onSuggestionSelected,
  });

  final ValueChanged<String> onSuggestionSelected;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = palette.isDark;
    final l10n = context.l10n;

    final suggestions = [
      l10n.chatQuickHelpOrder,
      l10n.chatQuickHelpShipping,
      l10n.chatQuickHelpPayment,
      l10n.chatQuickHelpReturn,
    ];

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Brand Logo / Headphone Platter
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    palette.primary.withValues(alpha: 0.15),
                    palette.secondary.withValues(alpha: 0.08),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: palette.primary.withValues(alpha: 0.12),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
                border: Border.all(
                  color: palette.primary.withValues(alpha: 0.25),
                  width: 1.5,
                ),
              ),
              child: const Center(
                child: YemeniBrandLogo(
                  size: 44,
                  isLight: false,
                  showText: false,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            // Online Badge
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(
                  color: const Color(0xFF10B981).withValues(alpha: 0.3),
                  width: 0.8,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFF10B981),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.onlineNow,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: const Color(0xFF059669),
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            // Title
            Text(
              l10n.chatEmptyTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: palette.textPrimary,
                  ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppSpacing.xs),

            // Subtitle
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Text(
                l10n.chatEmptySubtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: palette.textSecondary,
                      height: 1.5,
                    ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: AppSpacing.sectionGap),

            // Quick suggestion chips
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              alignment: WrapAlignment.center,
              children: suggestions.map((suggestion) {
                return Material(
                  color: isDark
                      ? palette.surfaceSecondary
                      : palette.surface,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onSuggestionSelected(suggestion);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        border: Border.all(
                          color: palette.border.withValues(alpha: 0.8),
                          width: 0.8,
                        ),
                        boxShadow: AppShadows.premiumCardShadow(context),
                      ),
                      child: Text(
                        suggestion,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: palette.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: AppSpacing.lg),

            // WhatsApp Escalation Option
            AppleButton(
              label: l10n.chatWhatsAppDirect,
              icon: Icons.chat_bubble_outline_rounded,
              style: AppleButtonStyle.tinted,
              size: AppleButtonSize.medium,
              shape: AppleButtonShape.capsule,
              color: const Color(0xFF25D366),
              onPressed: () {
                HapticFeedback.lightImpact();
                TWhatsAppHelper.openChat();
              },
            ),
          ],
        ),
      ),
    );
  }
}
