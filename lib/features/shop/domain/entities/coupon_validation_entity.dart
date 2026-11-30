import 'package:equatable/equatable.dart';

/// Result returned by `validate_coupon` RPC shared with SHANZA Dashboard.
class CouponValidationEntity extends Equatable {
  final bool valid;
  final String? reason;
  final String? couponId;
  final String? code;
  final String? discountType;
  final double discountValue;
  final double discountAmount;

  const CouponValidationEntity({
    required this.valid,
    this.reason,
    this.couponId,
    this.code,
    this.discountType,
    this.discountValue = 0,
    this.discountAmount = 0,
  });

  bool get isPercentage => discountType == 'percentage';

  @override
  List<Object?> get props => [
    valid,
    reason,
    couponId,
    code,
    discountType,
    discountValue,
    discountAmount,
  ];
}
