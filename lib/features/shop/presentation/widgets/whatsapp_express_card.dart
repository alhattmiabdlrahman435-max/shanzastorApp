import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/utils/helpers/whatsapp_helper.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';

/// Luxury high-converting WhatsApp express order card.
class WhatsAppExpressCard extends StatelessWidget {
  const WhatsAppExpressCard({
    super.key,
    required this.product,
    required this.quantity,
    this.selectedAttributes = const {},
  });

  final ProductEntity? product;
  final int quantity;
  final Map<String, dynamic> selectedAttributes;

  void _openWhatsApp(BuildContext context) {
    HapticFeedback.mediumImpact();
    final l10n = context.l10n;
    final msg = TWhatsAppHelper.buildOrderMessage(
      productName: product?.name ?? '',
      price: product?.effectivePrice ?? 0,
      currency: l10n.currencySymbol,
      quantity: quantity,
      selectedAttributes: selectedAttributes,
      productId: product?.id,
    );
    TWhatsAppHelper.openChat(message: msg);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = palette.isDark;
    const whatsappGreen = Color(0xFF25D366);

    return InkWell(
      onTap: () => _openWhatsApp(context),
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: whatsappGreen.withValues(alpha: isDark ? 0.12 : 0.08),
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(
            color: whatsappGreen.withValues(alpha: isDark ? 0.35 : 0.25),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            // WhatsApp Icon Circle
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: whatsappGreen.withValues(alpha: isDark ? 0.25 : 0.15),
              ),
              child: const Icon(
                Iconsax.message_favorite5,
                color: whatsappGreen,
                size: 24,
              ),
            ),
            const SizedBox(width: AppSpacing.md),

            // Text Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'طلب سريع ومباشر عبر واتساب',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: whatsappGreen,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'تحدث مباشرة مع فريق المبيعات لإتمام طلبك',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: palette.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Action Arrow
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: whatsappGreen.withValues(alpha: 0.15),
              ),
              child: Icon(
                context.isRtl ? Iconsax.arrow_left_2 : Iconsax.arrow_right_3,
                size: 16,
                color: whatsappGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
