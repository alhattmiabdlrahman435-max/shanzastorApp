import 'package:t_store/features/shop/domain/entities/shipping_zone_entity.dart';

class ShippingZoneModel extends ShippingZoneEntity {
  const ShippingZoneModel({
    required super.id,
    required super.governorate,
    super.district,
    required super.shippingFee,
    super.freeShippingThreshold,
    super.estimatedDaysMin,
    super.estimatedDaysMax,
    super.isActive,
    super.createdAt,
    super.updatedAt,
  });

  factory ShippingZoneModel.fromJson(Map<String, dynamic> json) {
    return ShippingZoneModel(
      id: json['id'] as String,
      governorate: json['governorate'] as String,
      district: json['district'] as String?,
      shippingFee: (json['shipping_fee'] as num?)?.toDouble() ?? 0,
      freeShippingThreshold: json['free_shipping_threshold'] != null
          ? (json['free_shipping_threshold'] as num).toDouble()
          : null,
      estimatedDaysMin: json['estimated_days_min'] as int? ?? 1,
      estimatedDaysMax: json['estimated_days_max'] as int? ?? 3,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }
}
