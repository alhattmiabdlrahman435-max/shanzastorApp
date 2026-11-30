import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_shadows.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/widgets/app_cached_image.dart';
import 'package:t_store/features/chat/domain/entities/chat_message_entity.dart';

/// Apple HIG-aligned chat message bubble with RTL support, distinct styling for
/// outgoing vs incoming messages, read receipts, and fail-safe image support.
class ChatMessageBubble extends StatelessWidget {
  const ChatMessageBubble({
    super.key,
    required this.message,
    required this.isMe,
    this.showAvatar = true,
  });

  final ChatMessageEntity message;
  final bool isMe;
  final bool showAvatar;

  String _formatTimestamp(BuildContext context, DateTime? time) {
    if (time == null) return '';
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat.jm(locale).format(time);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = palette.isDark;
    final timeStr = _formatTimestamp(context, message.createdAt);

    if (message.messageType == MessageType.system) {
      return Center(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: isDark
                ? palette.surfaceSecondary
                : palette.surfaceMuted.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: palette.border.withValues(alpha: 0.4),
              width: 0.5,
            ),
          ),
          child: Text(
            message.content,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: palette.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    final bubbleBorderRadius = BorderRadiusDirectional.only(
      topStart: const Radius.circular(AppRadius.cardMedium),
      topEnd: const Radius.circular(AppRadius.cardMedium),
      bottomStart: Radius.circular(isMe ? AppRadius.cardMedium : 4.0),
      bottomEnd: Radius.circular(isMe ? 4.0 : AppRadius.cardMedium),
    );

    final bubbleColor = isMe
        ? palette.primary
        : (isDark
            ? palette.surfaceSecondary
            : const Color(0xFFF1F5F9));

    final textColor = isMe
        ? Colors.white
        : palette.textPrimary;

    final subtextColor = isMe
        ? Colors.white.withValues(alpha: 0.75)
        : palette.textTertiary;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe && showAvatar) ...[
            _SupportAvatar(
              avatarUrl: message.senderAvatar,
              name: message.senderName,
            ),
            const SizedBox(width: AppSpacing.xs),
          ] else if (!isMe && !showAvatar) ...[
            const SizedBox(width: 36),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.76,
              ),
              decoration: BoxDecoration(
                color: bubbleColor,
                borderRadius: bubbleBorderRadius,
                boxShadow: isMe ? AppShadows.floatingButtonShadow(context) : null,
                border: isMe
                    ? null
                    : Border.all(
                        color: palette.border.withValues(alpha: 0.5),
                        width: 0.5,
                      ),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm + 2,
              ),
              child: Column(
                crossAxisAlignment:
                    isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isMe &&
                      message.senderName != null &&
                      message.senderName!.isNotEmpty) ...[
                    Text(
                      message.senderName!,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: palette.primary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 2),
                  ],
                  if (message.messageType == MessageType.image) ...[
                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(AppRadius.cardSmall),
                      child: AppCachedImage(
                        imageUrl: message.content,
                        width: double.infinity,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 4),
                  ] else ...[
                    SelectableText(
                      message.content,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: textColor,
                            fontSize: 14.5,
                            height: 1.4,
                          ),
                    ),
                  ],
                  const SizedBox(height: 3),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        timeStr,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: subtextColor,
                              fontSize: 10.5,
                            ),
                      ),
                      if (isMe) ...[
                        const SizedBox(width: 4),
                        Icon(
                          message.isRead ? Icons.done_all_rounded : Icons.done_rounded,
                          size: 13,
                          color: message.isRead
                              ? const Color(0xFF67E8F9)
                              : Colors.white.withValues(alpha: 0.7),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SupportAvatar extends StatelessWidget {
  const _SupportAvatar({this.avatarUrl, this.name});

  final String? avatarUrl;
  final String? name;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final initials = (name != null && name!.trim().isNotEmpty)
        ? name!.trim()[0].toUpperCase()
        : null;

    if (avatarUrl != null && avatarUrl!.isNotEmpty) {
      return Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: palette.primary, width: 1.2),
        ),
        child: ClipOval(
          child: AppCachedImage(
            imageUrl: avatarUrl!,
            width: 32,
            height: 32,
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: palette.primary.withValues(alpha: 0.12),
        shape: BoxShape.circle,
        border: Border.all(
          color: palette.primary.withValues(alpha: 0.4),
          width: 1,
        ),
      ),
      child: Center(
        child: initials != null
            ? Text(
                initials,
                style: TextStyle(
                  color: palette.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              )
            : Icon(
                Iconsax.headphone,
                size: 16,
                color: palette.primary,
              ),
      ),
    );
  }
}
