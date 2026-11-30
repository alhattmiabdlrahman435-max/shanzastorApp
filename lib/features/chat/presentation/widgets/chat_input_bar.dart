import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_shadows.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/utils/helpers/whatsapp_helper.dart';

/// Apple HIG-aligned chat input bar with RTL support, multi-line expansion,
/// haptic feedback, and quick WhatsApp escalation button.
class ChatInputBar extends StatefulWidget {
  const ChatInputBar({
    super.key,
    required this.onSend,
    this.isSending = false,
    this.initialText,
  });

  final ValueChanged<String> onSend;
  final bool isSending;
  final String? initialText;

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _hasContent = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText ?? '');
    _hasContent = _controller.text.trim().isNotEmpty;
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final hasText = _controller.text.trim().isNotEmpty;
    if (hasText != _hasContent) {
      setState(() => _hasContent = hasText);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty || widget.isSending) return;

    HapticFeedback.lightImpact();
    widget.onSend(text);
    _controller.clear();
    setState(() => _hasContent = false);
  }

  Future<void> _openWhatsAppEscalation() async {
    HapticFeedback.selectionClick();
    final currentText = _controller.text.trim();
    await TWhatsAppHelper.openChat(
      message: currentText.isNotEmpty ? currentText : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = palette.isDark;
    final l10n = context.l10n;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(
        AppSpacing.sm,
        AppSpacing.xs + 2,
        AppSpacing.sm,
        bottomInset > 0 ? bottomInset + 4 : AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? palette.surfaceSecondary
            : palette.surface,
        boxShadow: AppShadows.premiumCardShadow(context),
        border: Border(
          top: BorderSide(
            color: palette.border.withValues(alpha: 0.6),
            width: 0.5,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        bottom: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // WhatsApp quick action button
            Tooltip(
              message: l10n.chatWhatsAppDirect,
              child: InkWell(
                onTap: _openWhatsAppEscalation,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                child: Container(
                  width: 42,
                  height: 42,
                  margin: const EdgeInsetsDirectional.only(end: AppSpacing.xs),
                  decoration: BoxDecoration(
                    color: const Color(0xFF25D366).withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF25D366).withValues(alpha: 0.35),
                      width: 0.8,
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.chat_bubble_outline_rounded,
                      color: Color(0xFF25D366),
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),

            // Message text input field
            Expanded(
              child: Container(
                constraints: const BoxConstraints(maxHeight: 120),
                decoration: BoxDecoration(
                  color: isDark
                      ? palette.surfaceMuted
                      : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  border: Border.all(
                    color: palette.border.withValues(alpha: 0.8),
                    width: 0.8,
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: 2,
                ),
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  keyboardType: TextInputType.multiline,
                  minLines: 1,
                  maxLines: 4,
                  textInputAction: TextInputAction.newline,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: palette.textPrimary,
                        fontSize: 14.5,
                      ),
                  decoration: InputDecoration(
                    hintText: l10n.typeMessageHint,
                    hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: palette.textTertiary,
                          fontSize: 14,
                        ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.sm + 2,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: AppSpacing.xs),

            // Send Button
            Tooltip(
              message: l10n.sendButtonTooltip,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _hasContent && !widget.isSending
                      ? palette.primary
                      : palette.primary.withValues(alpha: 0.35),
                  boxShadow: _hasContent && !widget.isSending
                      ? AppShadows.floatingButtonShadow(context)
                      : null,
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    onTap: _hasContent && !widget.isSending ? _submit : null,
                    child: Center(
                      child: widget.isSending
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : const Icon(
                              Icons.send_rounded,
                              color: Colors.white,
                              size: 19,
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
