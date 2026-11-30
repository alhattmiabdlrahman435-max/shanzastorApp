import 'package:equatable/equatable.dart';

/// Public store configuration key-value record matching `public.store_settings`.
class StoreSettingsEntity extends Equatable {
  final String storeNameAr;
  final String storeNameEn;
  final String tagline;
  final String supportEmail;
  final String whatsappPhone;
  final bool whatsappEnabled;
  final String whatsappGreetingAr;
  final String currencyCode;
  final String currencySymbolAr;
  final String currencySymbolEn;
  final bool maintenanceEnabled;
  final String? maintenanceMessageAr;
  final int returnDays;
  final String? termsUrl;
  final String? privacyUrl;

  const StoreSettingsEntity({
    this.storeNameAr = 'شانزا - SHANZA',
    this.storeNameEn = 'SHANZA',
    this.tagline = 'SHOP EVERYTHING, ANYWHERE',
    this.supportEmail = 'support@shanza.ye',
    this.whatsappPhone = '967733271647',
    this.whatsappEnabled = true,
    this.whatsappGreetingAr = 'مرحباً SHANZA، أود الاستفسار عن طلب',
    this.currencyCode = 'YER',
    this.currencySymbolAr = 'ر.ي',
    this.currencySymbolEn = 'YER',
    this.maintenanceEnabled = false,
    this.maintenanceMessageAr,
    this.returnDays = 7,
    this.termsUrl,
    this.privacyUrl,
  });

  @override
  List<Object?> get props => [
    storeNameAr,
    storeNameEn,
    tagline,
    supportEmail,
    whatsappPhone,
    whatsappEnabled,
    whatsappGreetingAr,
    currencyCode,
    currencySymbolAr,
    currencySymbolEn,
    maintenanceEnabled,
    maintenanceMessageAr,
    returnDays,
    termsUrl,
    privacyUrl,
  ];
}
