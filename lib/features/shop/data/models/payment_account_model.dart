import 'package:t_store/features/shop/domain/entities/payment_account_entity.dart';

class PaymentAccountModel extends PaymentAccountEntity {
  const PaymentAccountModel({
    required super.id,
    required super.methodCode,
    required super.nameAr,
    required super.nameEn,
    super.accountName,
    super.accountNumber,
    super.instructionsAr,
    super.instructionsEn,
    super.requiresReceipt,
    super.sortOrder,
    super.isActive,
    super.updatedAt,
  });

  factory PaymentAccountModel.fromJson(Map<String, dynamic> json) {
    return PaymentAccountModel(
      id: json['id'] as String,
      methodCode: json['method_code'] as String,
      nameAr: json['name_ar'] as String? ?? '',
      nameEn: json['name_en'] as String? ?? '',
      accountName: json['account_name'] as String?,
      accountNumber: json['account_number'] as String?,
      instructionsAr: json['instructions_ar'] as String?,
      instructionsEn: json['instructions_en'] as String?,
      requiresReceipt: json['requires_receipt'] as bool? ?? true,
      sortOrder: json['sort_order'] as int? ?? 0,
      isActive: json['is_active'] as bool? ?? true,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }
}
