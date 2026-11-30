/* -- LIST OF Enums -- */

enum TextSizes { small, medium, large }

enum ProductAvailabilityStatus { inStock, outOfStock, lowStock }

/// Canonical order lifecycle matching PostgreSQL / SHANZA Dashboard (SRS FR-ORD-03).
enum OrderStatus {
  pending,
  confirmed,
  processing,
  shipped,
  delivered,
  cancelled,
  refunded,
}

extension OrderStatusX on OrderStatus {
  String get dbValue => name;

  bool get isTerminal =>
      this == OrderStatus.cancelled || this == OrderStatus.refunded;

  bool get isCustomerCancellable =>
      this == OrderStatus.pending || this == OrderStatus.confirmed;

  String get labelAr {
    switch (this) {
      case OrderStatus.pending:
        return 'قيد المراجعة';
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
        return 'مسترد';
    }
  }

  String get labelEn {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending Review';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
      case OrderStatus.refunded:
        return 'Refunded';
    }
  }

  static OrderStatus fromString(String? status) {
    if (status == null) return OrderStatus.pending;
    return OrderStatus.values.firstWhere(
      (e) => e.name.toLowerCase() == status.toLowerCase(),
      orElse: () => OrderStatus.pending,
    );
  }
}

/// Canonical payment statuses matching `dashboard/backend/config.py` `PAYMENT_STATUSES`.
enum PaymentStatus {
  pending,
  awaitingVerification,
  paid,
  failed,
  refunded,
}

extension PaymentStatusX on PaymentStatus {
  String get dbValue {
    switch (this) {
      case PaymentStatus.awaitingVerification:
        return 'awaiting_verification';
      default:
        return name;
    }
  }

  String get labelAr {
    switch (this) {
      case PaymentStatus.pending:
        return 'بانتظار الدفع';
      case PaymentStatus.awaitingVerification:
        return 'بانتظار التحقق';
      case PaymentStatus.paid:
        return 'مدفوع';
      case PaymentStatus.failed:
        return 'فشل الدفع';
      case PaymentStatus.refunded:
        return 'مسترد';
    }
  }

  String get labelEn {
    switch (this) {
      case PaymentStatus.pending:
        return 'Pending';
      case PaymentStatus.awaitingVerification:
        return 'Awaiting Verification';
      case PaymentStatus.paid:
        return 'Paid';
      case PaymentStatus.failed:
        return 'Failed';
      case PaymentStatus.refunded:
        return 'Refunded';
    }
  }

  static PaymentStatus fromString(String? status) {
    switch (status?.toLowerCase()) {
      case 'awaiting_verification':
        return PaymentStatus.awaitingVerification;
      case 'paid':
        return PaymentStatus.paid;
      case 'failed':
        return PaymentStatus.failed;
      case 'refunded':
        return PaymentStatus.refunded;
      default:
        return PaymentStatus.pending;
    }
  }
}

/// Canonical order sources matching `dashboard/backend/config.py` `ORDER_SOURCES`.
enum OrderSource { app, whatsapp, adminManual }

extension OrderSourceX on OrderSource {
  String get dbValue =>
      this == OrderSource.adminManual ? 'admin_manual' : name;

  static OrderSource fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'whatsapp':
        return OrderSource.whatsapp;
      case 'admin_manual':
        return OrderSource.adminManual;
      default:
        return OrderSource.app;
    }
  }
}

/// Canonical Yemeni payment method codes matching `payment_accounts.method_code`.
enum PaymentMethods {
  cash,
  kuraimi,
  oneCash,
  mfloos,
  floosak,
  jaib,
  jawali,
  exchangeTransfer,
}

typedef PaymentMethodCode = PaymentMethods;

extension PaymentMethodsX on PaymentMethods {
  String get methodCode {
    switch (this) {
      case PaymentMethods.cash:
        return 'cash';
      case PaymentMethods.kuraimi:
        return 'kuraimi';
      case PaymentMethods.oneCash:
        return 'one_cash';
      case PaymentMethods.mfloos:
        return 'mfloos';
      case PaymentMethods.floosak:
        return 'floosak';
      case PaymentMethods.jaib:
        return 'jaib';
      case PaymentMethods.jawali:
        return 'jawali';
      case PaymentMethods.exchangeTransfer:
        return 'exchange_transfer';
    }
  }

  static PaymentMethods fromCode(String? code) {
    switch (code?.toLowerCase()) {
      case 'kuraimi':
        return PaymentMethods.kuraimi;
      case 'one_cash':
        return PaymentMethods.oneCash;
      case 'mfloos':
        return PaymentMethods.mfloos;
      case 'floosak':
        return PaymentMethods.floosak;
      case 'jaib':
        return PaymentMethods.jaib;
      case 'jawali':
        return PaymentMethods.jawali;
      case 'exchange_transfer':
        return PaymentMethods.exchangeTransfer;
      default:
        return PaymentMethods.cash;
    }
  }
}

/// Canonical RBAC user roles matching `dashboard/backend/config.py` `ALL_ROLES`.
enum UserRole {
  customer,
  superAdmin,
  storeManager,
  orderOperator,
  warehouseStaff,
  supportAgent,
}

extension UserRoleX on UserRole {
  String get dbValue {
    switch (this) {
      case UserRole.customer:
        return 'customer';
      case UserRole.superAdmin:
        return 'super_admin';
      case UserRole.storeManager:
        return 'store_manager';
      case UserRole.orderOperator:
        return 'order_operator';
      case UserRole.warehouseStaff:
        return 'warehouse_staff';
      case UserRole.supportAgent:
        return 'support_agent';
    }
  }

  bool get isStaff => this != UserRole.customer;

  static UserRole fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'super_admin':
        return UserRole.superAdmin;
      case 'store_manager':
        return UserRole.storeManager;
      case 'order_operator':
        return UserRole.orderOperator;
      case 'warehouse_staff':
        return UserRole.warehouseStaff;
      case 'support_agent':
        return UserRole.supportAgent;
      default:
        return UserRole.customer;
    }
  }
}
