import 'package:url_launcher/url_launcher.dart';

class TWhatsAppHelper {
  TWhatsAppHelper._();

  static String _defaultSupportPhone = '967733271647';

  /// Default customer service WhatsApp number for SHANZA Yemen
  /// Synchronized dynamically from `store_settings['whatsapp_support']`.
  static String get defaultSupportPhone => _defaultSupportPhone;

  static void updateDefaultSupportPhone(String phone) {
    final cleanPhone = phone.replaceAll(RegExp(r'\D'), '');
    if (cleanPhone.isNotEmpty) {
      _defaultSupportPhone = cleanPhone;
    }
  }

  /// Opens WhatsApp conversation with [phone] (digits with country code, without +)
  static Future<bool> openChat({
    String? phone,
    String? message,
  }) async {
    final cleanPhone = (phone ?? _defaultSupportPhone).replaceAll(
      RegExp(r'\D'),
      '',
    );
    final encodedMessage = message != null ? Uri.encodeComponent(message) : '';
    final url = Uri.parse('https://wa.me/$cleanPhone?text=$encodedMessage');

    try {
      if (await canLaunchUrl(url)) {
        return await launchUrl(url, mode: LaunchMode.externalApplication);
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Builds a formatted product order message for WhatsApp
  static String buildOrderMessage({
    required String productName,
    required double price,
    required String currency,
    int quantity = 1,
    Map<String, dynamic>? selectedAttributes,
    String? productId,
  }) {
    final buffer = StringBuffer();
    buffer.writeln('مرحباً SHANZA، أود طلب المنتج التالي:');
    buffer.writeln('📦 المنتج: $productName');
    if (productId != null) {
      buffer.writeln(
        '🔖 كود المنتج: #${productId.substring(0, productId.length > 8 ? 8 : productId.length).toUpperCase()}',
      );
    }
    buffer.writeln('💵 السعر: $price $currency');
    buffer.writeln('🔢 الكمية: $quantity');

    if (selectedAttributes != null && selectedAttributes.isNotEmpty) {
      final attrs = selectedAttributes.entries
          .map((e) => '${e.key}: ${e.value}')
          .join(', ');
      buffer.writeln('🎨 المواصفات: $attrs');
    }

    final total = price * quantity;
    buffer.writeln('💰 الإجمالي: $total $currency');
    buffer.writeln('يرجى تأكيد التوافر وطريقة الاستلام. شكراً لكم!');
    return buffer.toString();
  }
}
