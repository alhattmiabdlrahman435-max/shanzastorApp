import 'package:equatable/equatable.dart';

/// Dynamic Yemeni payment account entity matching `public.payment_accounts`.
class PaymentAccountEntity extends Equatable {
  final String id;
  final String methodCode;
  final String nameAr;
  final String nameEn;
  final String? accountName;
  final String? accountNumber;
  final String? instructionsAr;
  final String? instructionsEn;
  final bool requiresReceipt;
  final int sortOrder;
  final bool isActive;
  final DateTime? updatedAt;

  const PaymentAccountEntity({
    required this.id,
    required this.methodCode,
    required this.nameAr,
    required this.nameEn,
    this.accountName,
    this.accountNumber,
    this.instructionsAr,
    this.instructionsEn,
    this.requiresReceipt = true,
    this.sortOrder = 0,
    this.isActive = true,
    this.updatedAt,
  });

  String localizedName(String localeCode) =>
      localeCode.toLowerCase().startsWith('ar') ? nameAr : nameEn;

  String? localizedInstructions(String localeCode) =>
      localeCode.toLowerCase().startsWith('ar')
          ? (instructionsAr ?? instructionsEn)
          : (instructionsEn ?? instructionsAr);

  bool get isCashOnDelivery => methodCode == 'cash';

  @override
  List<Object?> get props => [
    id,
    methodCode,
    nameAr,
    nameEn,
    accountName,
    accountNumber,
    instructionsAr,
    instructionsEn,
    requiresReceipt,
    sortOrder,
    isActive,
    updatedAt,
  ];
}
