import 'package:equatable/equatable.dart';

/// Dynamic governorate/district shipping rate matching `public.shipping_zones`.
class ShippingZoneEntity extends Equatable {
  final String id;
  final String governorate;
  final String? district;
  final double shippingFee;
  final double? freeShippingThreshold;
  final int estimatedDaysMin;
  final int estimatedDaysMax;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ShippingZoneEntity({
    required this.id,
    required this.governorate,
    this.district,
    required this.shippingFee,
    this.freeShippingThreshold,
    this.estimatedDaysMin = 1,
    this.estimatedDaysMax = 3,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  /// Matches `create_order_atomic` RPC free-shipping logic identically.
  double effectiveFeeForSubtotal(double subtotal) {
    if (freeShippingThreshold != null && subtotal >= freeShippingThreshold!) {
      return 0;
    }
    return shippingFee;
  }

  @override
  List<Object?> get props => [
    id,
    governorate,
    district,
    shippingFee,
    freeShippingThreshold,
    estimatedDaysMin,
    estimatedDaysMax,
    isActive,
    createdAt,
    updatedAt,
  ];
}
