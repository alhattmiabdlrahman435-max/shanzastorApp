import 'package:t_store/features/shop/domain/entities/store_settings_entity.dart';

class StoreSettingsModel extends StoreSettingsEntity {
  const StoreSettingsModel({
    super.storeNameAr,
    super.storeNameEn,
    super.tagline,
    super.supportEmail,
    super.whatsappPhone,
    super.whatsappEnabled,
    super.whatsappGreetingAr,
    super.currencyCode,
    super.currencySymbolAr,
    super.currencySymbolEn,
    super.maintenanceEnabled,
    super.maintenanceMessageAr,
    super.returnDays,
    super.termsUrl,
    super.privacyUrl,
  });

  /// Builds [StoreSettingsModel] from rows returned by `SELECT key, value FROM store_settings`.
  factory StoreSettingsModel.fromRows(List<Map<String, dynamic>> rows) {
    final byKey = <String, Map<String, dynamic>>{};
    for (final row in rows) {
      final key = row['key'] as String?;
      final val = row['value'];
      if (key != null && val is Map) {
        byKey[key] = Map<String, dynamic>.from(val);
      }
    }

    final identity = byKey['store_identity'] ?? const <String, dynamic>{};
    final whatsapp = byKey['whatsapp_support'] ?? const <String, dynamic>{};
    final currency = byKey['currency'] ?? const <String, dynamic>{};
    final maintenance = byKey['maintenance_mode'] ?? const <String, dynamic>{};
    final policies = byKey['policies'] ?? const <String, dynamic>{};

    return StoreSettingsModel(
      storeNameAr: identity['name_ar'] as String? ?? 'شانزا - SHANZA',
      storeNameEn: identity['name_en'] as String? ?? 'SHANZA',
      tagline: identity['tagline'] as String? ?? 'SHOP EVERYTHING, ANYWHERE',
      supportEmail:
          identity['support_email'] as String? ?? 'support@shanza.ye',
      whatsappPhone: whatsapp['phone'] as String? ?? '967733271647',
      whatsappEnabled: whatsapp['enabled'] as bool? ?? true,
      whatsappGreetingAr:
          whatsapp['greeting_ar'] as String? ??
          'مرحباً SHANZA، أود الاستفسار عن طلب',
      currencyCode: currency['code'] as String? ?? 'YER',
      currencySymbolAr: currency['symbol_ar'] as String? ?? 'ر.ي',
      currencySymbolEn: currency['symbol_en'] as String? ?? 'YER',
      maintenanceEnabled: maintenance['enabled'] as bool? ?? false,
      maintenanceMessageAr: maintenance['message_ar'] as String?,
      returnDays: (policies['return_days'] as num?)?.toInt() ?? 7,
      termsUrl: policies['terms_url'] as String?,
      privacyUrl: policies['privacy_url'] as String?,
    );
  }
}
