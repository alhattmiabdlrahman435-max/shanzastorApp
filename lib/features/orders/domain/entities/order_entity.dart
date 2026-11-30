import 'package:equatable/equatable.dart';
import 'package:t_store/core/utils/constants/enums.dart';

export 'package:t_store/core/utils/constants/enums.dart'
    show
        OrderStatus,
        OrderStatusX,
        PaymentStatus,
        PaymentStatusX,
        OrderSource,
        OrderSourceX,
        PaymentMethods,
        PaymentMethodsX;

class OrderEntity extends Equatable {
  final String id;
  final String? orderNumber;
  final String userId;
  final String? addressId;
  final String? couponId;
  final String? shippingZoneId;
  final OrderStatus status;
  final double subtotal;
  final double shippingCost;
  final double discount;
  final double total;
  final String? couponCode;
  final String paymentMethod;
  final String? paymentStatus;
  final String? paymentReference;
  final String? paymentReceiptUrl;
  final DateTime? paymentVerifiedAt;
  final String source;
  final String? assignedDriverName;
  final String? assignedDriverPhone;
  final String? trackingNumber;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Joined data
  final List<OrderItemEntity> items;
  final AddressSnapshotEntity? shippingAddress;

  const OrderEntity({
    required this.id,
    this.orderNumber,
    required this.userId,
    this.addressId,
    this.couponId,
    this.shippingZoneId,
    required this.status,
    required this.subtotal,
    this.shippingCost = 0,
    this.discount = 0,
    required this.total,
    this.couponCode,
    required this.paymentMethod,
    this.paymentStatus,
    this.paymentReference,
    this.paymentReceiptUrl,
    this.paymentVerifiedAt,
    this.source = 'app',
    this.assignedDriverName,
    this.assignedDriverPhone,
    this.trackingNumber,
    this.notes,
    this.createdAt,
    this.updatedAt,
    this.items = const [],
    this.shippingAddress,
  });

  String get displayOrderNumber {
    if (orderNumber != null && orderNumber!.trim().isNotEmpty) {
      return orderNumber!;
    }
    return id.length > 8 ? id.substring(0, 8).toUpperCase() : id.toUpperCase();
  }

  PaymentStatus get parsedPaymentStatus =>
      PaymentStatusX.fromString(paymentStatus);

  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return 'قيد الانتظار';
      case OrderStatus.confirmed:
        return 'تم التأكيد';
      case OrderStatus.processing:
        return 'قيد التجهيز';
      case OrderStatus.shipped:
        return 'تم الشحن';
      case OrderStatus.delivered:
        return 'تم التوصيل';
      case OrderStatus.cancelled:
        return 'ملغي';
      case OrderStatus.refunded:
        return 'مسترجع';
    }
  }

  bool get canCancel => status.isCustomerCancellable;

  @override
  List<Object?> get props => [
    id,
    orderNumber,
    userId,
    addressId,
    couponId,
    shippingZoneId,
    status,
    subtotal,
    shippingCost,
    discount,
    total,
    couponCode,
    paymentMethod,
    paymentStatus,
    paymentReference,
    paymentReceiptUrl,
    paymentVerifiedAt,
    source,
    assignedDriverName,
    assignedDriverPhone,
    trackingNumber,
    notes,
    createdAt,
    updatedAt,
  ];
}

class OrderItemEntity extends Equatable {
  final String id;
  final String orderId;
  final String productId;
  final String? variationId;
  final String productName;
  final String? productImage;
  final double price;
  final int quantity;
  final Map<String, dynamic>? selectedAttributes;

  const OrderItemEntity({
    required this.id,
    required this.orderId,
    required this.productId,
    this.variationId,
    required this.productName,
    this.productImage,
    required this.price,
    required this.quantity,
    this.selectedAttributes,
  });

  double get totalPrice => price * quantity;

  @override
  List<Object?> get props => [
    id,
    orderId,
    productId,
    variationId,
    productName,
    productImage,
    price,
    quantity,
    selectedAttributes,
  ];
}

class AddressSnapshotEntity extends Equatable {
  final String fullName;
  final String phone;
  final String addressLine1;
  final String? addressLine2;
  final String city;
  final String? state;
  final String? postalCode;
  final String country;

  const AddressSnapshotEntity({
    required this.fullName,
    required this.phone,
    String? addressLine1,
    String? address,
    this.addressLine2,
    required this.city,
    this.state,
    this.postalCode,
    required this.country,
  }) : addressLine1 = addressLine1 ?? address ?? '';

  /// Compatibility alias for callers accessing `.address`; matches DB `address_line1`.
  String get address => addressLine1;

  String get fullAddress {
    final parts = [
      addressLine1,
      if (addressLine2 != null && addressLine2!.isNotEmpty) addressLine2!,
      city,
      if (state != null && state!.isNotEmpty) state!,
      country,
    ];
    return parts.join(', ');
  }

  @override
  List<Object?> get props => [
    fullName,
    phone,
    addressLine1,
    addressLine2,
    city,
    state,
    postalCode,
    country,
  ];
}
