import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/utils/helpers/whatsapp_helper.dart';
import 'package:t_store/core/widgets/app_app_bar.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/apple_button.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';
import 'package:t_store/features/chat/domain/entities/chat_message_entity.dart';
import 'package:t_store/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:t_store/features/chat/presentation/cubit/chat_state.dart';
import 'package:t_store/features/chat/presentation/widgets/chat_empty_state.dart';
import 'package:t_store/features/chat/presentation/widgets/chat_input_bar.dart';
import 'package:t_store/features/chat/presentation/widgets/chat_message_bubble.dart';
import 'package:url_launcher/url_launcher.dart';

/// Full-featured Support and Peer-to-Peer Chat screen adhering to Apple HIG (iOS 18)
/// and authentic Yemeni e-commerce identity.
class ChatView extends StatelessWidget {
  const ChatView({
    super.key,
    this.otherUserId,
    this.otherUserName,
    this.otherUserAvatar,
    this.initialMessage,
  });

  /// The UUID of the user/support account being messaged.
  /// Defaults to standard customer support receiver when null.
  final String? otherUserId;
  final String? otherUserName;
  final String? otherUserAvatar;
  final String? initialMessage;

  static const String defaultSupportUserId =
      '00000000-0000-0000-0000-000000000001';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, authState) {
        if (authState is! AuthAuthenticated) {
          return _GuestChatView(
            initialMessage: initialMessage,
          );
        }

        final currentUserId = authState.user.id;
        final targetUserId = (otherUserId != null && otherUserId!.isNotEmpty)
            ? otherUserId!
            : defaultSupportUserId;

        return BlocProvider<ChatCubit>(
          create: (_) => sl<ChatCubit>()
            ..getMessages(targetUserId)
            ..startListening(),
          child: _AuthenticatedChatView(
            currentUserId: currentUserId,
            targetUserId: targetUserId,
            otherUserName: otherUserName,
            otherUserAvatar: otherUserAvatar,
            initialMessage: initialMessage,
          ),
        );
      },
    );
  }
}

class _AuthenticatedChatView extends StatefulWidget {
  const _AuthenticatedChatView({
    required this.currentUserId,
    required this.targetUserId,
    this.otherUserName,
    this.otherUserAvatar,
    this.initialMessage,
  });

  final String currentUserId;
  final String targetUserId;
  final String? otherUserName;
  final String? otherUserAvatar;
  final String? initialMessage;

  @override
  State<_AuthenticatedChatView> createState() => _AuthenticatedChatViewState();
}

class _AuthenticatedChatViewState extends State<_AuthenticatedChatView> {
  final ScrollController _scrollController = ScrollController();
  List<ChatMessageEntity> _cachedMessages = [];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _callCustomerSupport() async {
    HapticFeedback.lightImpact();
    final url = Uri.parse('tel:${TWhatsAppHelper.defaultSupportPhone}');
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      }
    } catch (_) {}
  }

  void _handleSendMessage(BuildContext context, String content) {
    context.read<ChatCubit>().sendMessage(
          receiverId: widget.targetUserId,
          content: content,
        );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = palette.isDark;
    final l10n = context.l10n;
    final displayName = widget.otherUserName ?? l10n.supportTitle;

    return AppScaffold(
      safeAreaBottom: false,
      appBar: AppAppBar(
        showBackButton: true,
        titleWidget: Row(
          children: [
            // Avatar with verified badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: palette.primary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: palette.primary.withValues(alpha: 0.4),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Iconsax.headphone,
                      size: 20,
                      color: palette.primary,
                    ),
                  ),
                ),
                PositionedDirectional(
                  bottom: -1,
                  end: -1,
                  child: Container(
                    width: 11,
                    height: 11,
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isDark ? palette.surface : Colors.white,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    displayName,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFF10B981),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        l10n.onlineNow,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: const Color(0xFF059669),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          // Direct Call
          IconButton(
            tooltip: 'اتصال بخدمة العملاء',
            icon: Icon(Iconsax.call, color: palette.textPrimary, size: 22),
            onPressed: _callCustomerSupport,
          ),
          // Direct WhatsApp
          IconButton(
            tooltip: l10n.chatWhatsAppDirect,
            icon: const Icon(
              Icons.chat_bubble_outline_rounded,
              color: Color(0xFF25D366),
              size: 22,
            ),
            onPressed: () {
              HapticFeedback.selectionClick();
              TWhatsAppHelper.openChat();
            },
          ),
        ],
      ),
      body: BlocConsumer<ChatCubit, ChatState>(
        listener: (context, state) {
          if (state is MessageSent || state is NewMessageReceived) {
            _scrollToBottom();
          } else if (state is ChatError) {
            THelperFunctions.showSnackBar(
              context: context,
              message: l10n.failedToSendMessage,
              type: SnackBarType.error,
            );
          }
        },
        builder: (context, state) {
          final isSending = state is MessageSending;

          if (state is ChatLoaded) {
            _cachedMessages = state.messages;
          }

          final messages = _cachedMessages;
          final isLoading = state is ChatLoading && messages.isEmpty;

          return Column(
            children: [
              // Chat Content Area
              Expanded(
                child: isLoading
                    ? const Center(child: CupertinoActivityIndicator(radius: 14))
                    : messages.isEmpty
                        ? ChatEmptyState(
                            onSuggestionSelected: (suggestion) {
                              _handleSendMessage(context, suggestion);
                            },
                          )
                        : ListView.builder(
                            controller: _scrollController,
                            reverse: true,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm,
                            ),
                            itemCount: messages.length,
                            itemBuilder: (context, index) {
                              final message = messages[index];
                              final isMe = message.isFromUser(widget.currentUserId);
                              return ChatMessageBubble(
                                message: message,
                                isMe: isMe,
                              );
                            },
                          ),
              ),

              // Bottom Input Bar
              ChatInputBar(
                isSending: isSending,
                initialText: widget.initialMessage,
                onSend: (text) => _handleSendMessage(context, text),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Fallback view for Guest users prompting sign-in or instant WhatsApp support.
class _GuestChatView extends StatelessWidget {
  const _GuestChatView({this.initialMessage});

  final String? initialMessage;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    return AppScaffold(
      appBar: AppAppBar(
        showBackButton: true,
        title: l10n.liveChatSupport,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: AppCard(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: palette.primary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      Iconsax.messages_2,
                      size: 36,
                      color: palette.primary,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  l10n.chatEmptyTitle,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.chatLoginPrompt,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: palette.textSecondary,
                        height: 1.4,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppleButton(
                  label: l10n.signIn,
                  icon: Iconsax.login,
                  style: AppleButtonStyle.filled,
                  size: AppleButtonSize.large,
                  isFullWidth: true,
                  onPressed: () {
                    THelperFunctions.navigateToScreen(
                      context,
                      const LoginView(),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                AppleButton(
                  label: l10n.chatWhatsAppDirect,
                  icon: Icons.chat_bubble_outline_rounded,
                  style: AppleButtonStyle.tinted,
                  color: const Color(0xFF25D366),
                  size: AppleButtonSize.large,
                  isFullWidth: true,
                  onPressed: () {
                    TWhatsAppHelper.openChat(message: initialMessage);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
