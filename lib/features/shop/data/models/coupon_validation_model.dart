import 'package:t_store/features/shop/domain/entities/coupon_validation_entity.dart';

class CouponValidationModel extends CouponValidationEntity {
  const CouponValidationModel({
    required super.valid,
    super.reason,
    super.couponId,
    super.code,
    super.discountType,
    super.discountValue,
    super.discountAmount,
  });

  factory CouponValidationModel.fromJson(Map<String, dynamic> json) {
    return CouponValidationModel(
      valid: json['valid'] as bool? ?? false,
      reason: json['reason'] as String?,
      couponId: json['coupon_id'] as String?,
      code: json['code'] as String?,
      discountType: json['discount_type'] as String?,
      discountValue: (json['discount_value'] as num?)?.toDouble() ?? 0,
      discountAmount: (json['discount_amount'] as num?)?.toDouble() ?? 0,
    );
  }
}
