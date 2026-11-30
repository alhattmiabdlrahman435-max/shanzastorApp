import 'package:t_store/core/widgets/app_cached_image.dart';
import 'package:t_store/features/orders/domain/entities/order_entity.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    super.orderNumber,
    required super.userId,
    super.addressId,
    super.couponId,
    super.shippingZoneId,
    required super.status,
    required super.subtotal,
    super.shippingCost,
    super.discount,
    required super.total,
    super.couponCode,
    required super.paymentMethod,
    super.paymentStatus,
    super.paymentReference,
    super.paymentReceiptUrl,
    super.paymentVerifiedAt,
    super.source,
    super.assignedDriverName,
    super.assignedDriverPhone,
    super.trackingNumber,
    super.notes,
    super.createdAt,
    super.updatedAt,
    super.items,
    super.shippingAddress,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      orderNumber: json['order_number'] as String?,
      userId: (json['user_id'] as String?) ?? '',
      addressId: json['address_id'] as String?,
      couponId: json['coupon_id'] as String?,
      shippingZoneId: json['shipping_zone_id'] as String?,
      status: OrderStatusX.fromString(json['status'] as String?),
      subtotal: (json['subtotal'] as num).toDouble(),
      shippingCost: (json['shipping_cost'] as num?)?.toDouble() ?? 0,
      discount: (json['discount'] as num?)?.toDouble() ?? 0,
      total: (json['total'] as num).toDouble(),
      couponCode: json['coupon_code'] as String?,
      paymentMethod: json['payment_method'] as String? ?? 'cash',
      paymentStatus: json['payment_status'] as String?,
      paymentReference: json['payment_reference'] as String?,
      paymentReceiptUrl: json['payment_receipt_url'] as String?,
      paymentVerifiedAt: json['payment_verified_at'] != null
          ? DateTime.parse(json['payment_verified_at'] as String)
          : null,
      source: json['source'] as String? ?? 'app',
      assignedDriverName: json['assigned_driver_name'] as String?,
      assignedDriverPhone: json['assigned_driver_phone'] as String?,
      trackingNumber: json['tracking_number'] as String?,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      items: json['order_items'] != null
          ? (json['order_items'] as List)
                .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
                .toList()
          : [],
      shippingAddress: json['shipping_address'] != null
          ? AddressSnapshotModel.fromJson(
              json['shipping_address'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (orderNumber != null) 'order_number': orderNumber,
      'user_id': userId,
      'address_id': addressId,
      if (couponId != null) 'coupon_id': couponId,
      if (shippingZoneId != null) 'shipping_zone_id': shippingZoneId,
      'status': status.name,
      'subtotal': subtotal,
      'shipping_cost': shippingCost,
      'discount': discount,
      'total': total,
      'coupon_code': couponCode,
      'payment_method': paymentMethod,
      'payment_status': paymentStatus,
      if (paymentReference != null) 'payment_reference': paymentReference,
      if (paymentReceiptUrl != null) 'payment_receipt_url': paymentReceiptUrl,
      'source': source,
      'notes': notes,
      'shipping_address': shippingAddress != null
          ? AddressSnapshotModel(
              fullName: shippingAddress!.fullName,
              phone: shippingAddress!.phone,
              addressLine1: shippingAddress!.addressLine1,
              addressLine2: shippingAddress!.addressLine2,
              city: shippingAddress!.city,
              state: shippingAddress!.state,
              postalCode: shippingAddress!.postalCode,
              country: shippingAddress!.country,
            ).toJson()
          : null,
    };
  }
}

class OrderItemModel extends OrderItemEntity {
  const OrderItemModel({
    required super.id,
    required super.orderId,
    required super.productId,
    super.variationId,
    required super.productName,
    super.productImage,
    required super.price,
    required super.quantity,
    super.selectedAttributes,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    final rawImage = json['product_image'] as String?;
    return OrderItemModel(
      id: json['id'] as String,
      orderId: json['order_id'] as String,
      productId: json['product_id'] as String,
      variationId: json['variation_id'] as String?,
      productName: json['product_name'] as String,
      productImage:
          rawImage != null ? AppCachedImage.sanitizeImageUrl(rawImage) : null,
      price: (json['price'] as num).toDouble(),
      quantity: json['quantity'] as int,
      selectedAttributes: json['selected_attributes'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order_id': orderId,
      'product_id': productId,
      if (variationId != null) 'variation_id': variationId,
      'product_name': productName,
      'product_image': productImage,
      'price': price,
      'quantity': quantity,
      'selected_attributes': selectedAttributes,
    };
  }
}

class AddressSnapshotModel extends AddressSnapshotEntity {
  const AddressSnapshotModel({
    required super.fullName,
    required super.phone,
    super.addressLine1,
    super.address,
    super.addressLine2,
    required super.city,
    super.state,
    super.postalCode,
    required super.country,
  });

  factory AddressSnapshotModel.fromJson(Map<String, dynamic> json) {
    return AddressSnapshotModel(
      fullName: json['full_name'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      addressLine1:
          json['address_line1'] as String? ?? json['address'] as String? ?? '',
      addressLine2: json['address_line2'] as String?,
      city: json['city'] as String? ?? '',
      state: json['state'] as String?,
      postalCode: json['postal_code'] as String?,
      country: json['country'] as String? ?? 'اليمن',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'phone': phone,
      'address_line1': addressLine1,
      if (addressLine2 != null) 'address_line2': addressLine2,
      'city': city,
      if (state != null) 'state': state,
      if (postalCode != null) 'postal_code': postalCode,
      'country': country,
    };
  }
}
