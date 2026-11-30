/// Supabase Table Names
///
/// Centralized table, column, and RPC names matching PostgreSQL / SHANZA Dashboard 1:1.
class SupabaseTables {
  // User & RBAC
  static const String profiles = 'profiles';
  static const String addresses = 'addresses';

  // Catalog
  static const String categories = 'categories';
  static const String brands = 'brands';
  static const String products = 'products';
  static const String productVariations = 'product_variations';
  static const String inventoryMovements = 'inventory_movements';

  // Shopping & Checkout
  static const String wishlist = 'wishlist';
  static const String cartItems = 'cart_items';
  static const String coupons = 'coupons';
  static const String couponUsages = 'coupon_usages';
  static const String paymentAccounts = 'payment_accounts';
  static const String shippingZones = 'shipping_zones';

  // Orders & Fulfillment
  static const String orders = 'orders';
  static const String orderItems = 'order_items';
  static const String orderStatusHistory = 'order_status_history';

  // Reviews
  static const String reviews = 'reviews';

  // Marketing
  static const String banners = 'banners';
  static const String flashSales = 'flash_sales';
  static const String flashSaleItems = 'flash_sale_items';

  // Communication & Notifications
  static const String supportConversations = 'support_conversations';
  static const String chatMessages = 'chat_messages';
  static const String notificationCampaigns = 'notification_campaigns';
  static const String notifications = 'notifications';

  // Store Settings & Audit (Staff writes, storeSettings readable by customers)
  static const String storeSettings = 'store_settings';
  static const String adminAuditLogs = 'admin_audit_logs';
}

/// Canonical Supabase PostgreSQL RPC function names shared with SHANZA Dashboard.
class SupabaseRpcs {
  static const String getEmailByPhone = 'get_email_by_phone';
  static const String validateCoupon = 'validate_coupon';
  static const String createOrderAtomic = 'create_order_atomic';
  static const String updateOrderStatus = 'update_order_status';
}

/// Supabase Column Names for common and domain-specific fields.
class SupabaseColumns {
  // Common
  static const String id = 'id';
  static const String createdAt = 'created_at';
  static const String updatedAt = 'updated_at';
  static const String sortOrder = 'sort_order';

  // User & Profiles
  static const String userId = 'user_id';
  static const String email = 'email';
  static const String fullName = 'full_name';
  static const String phone = 'phone';
  static const String avatarUrl = 'avatar_url';
  static const String role = 'role';
  static const String isBlocked = 'is_blocked';
  static const String blockedReason = 'blocked_reason';
  static const String lastSeenAt = 'last_seen_at';

  // Addresses & Geo
  static const String addressLine1 = 'address_line1';
  static const String addressLine2 = 'address_line2';
  static const String city = 'city';
  static const String state = 'state';
  static const String postalCode = 'postal_code';
  static const String country = 'country';
  static const String isDefault = 'is_default';
  static const String latitude = 'latitude';
  static const String longitude = 'longitude';

  // Catalog (Products / Categories / Brands / Variations)
  static const String productId = 'product_id';
  static const String variationId = 'variation_id';
  static const String categoryId = 'category_id';
  static const String brandId = 'brand_id';
  static const String name = 'name';
  static const String nameAr = 'name_ar';
  static const String nameEn = 'name_en';
  static const String slug = 'slug';
  static const String title = 'title';
  static const String description = 'description';
  static const String descriptionAr = 'description_ar';
  static const String descriptionEn = 'description_en';
  static const String sku = 'sku';
  static const String price = 'price';
  static const String salePrice = 'sale_price';
  static const String stock = 'stock';
  static const String lowStockThreshold = 'low_stock_threshold';
  static const String hasVariations = 'has_variations';
  static const String attributes = 'attributes';
  static const String attributeValues = 'attribute_values';
  static const String attributesHash = 'attributes_hash';
  static const String selectedAttributes = 'selected_attributes';
  static const String thumbnail = 'thumbnail';
  static const String images = 'images';
  static const String imageUrl = 'image_url';
  static const String logoUrl = 'logo_url';
  static const String isFeatured = 'is_featured';
  static const String isActive = 'is_active';
  static const String rating = 'rating';
  static const String reviewsCount = 'reviews_count';

  // Orders & Fulfillment
  static const String orderId = 'order_id';
  static const String orderNumber = 'order_number';
  static const String couponId = 'coupon_id';
  static const String couponCode = 'coupon_code';
  static const String shippingZoneId = 'shipping_zone_id';
  static const String status = 'status';
  static const String subtotal = 'subtotal';
  static const String shippingCost = 'shipping_cost';
  static const String discount = 'discount';
  static const String total = 'total';
  static const String quantity = 'quantity';
  static const String paymentMethod = 'payment_method';
  static const String paymentStatus = 'payment_status';
  static const String paymentReference = 'payment_reference';
  static const String paymentReceiptUrl = 'payment_receipt_url';
  static const String paymentVerifiedBy = 'payment_verified_by';
  static const String paymentVerifiedAt = 'payment_verified_at';
  static const String shippingAddress = 'shipping_address';
  static const String source = 'source';
  static const String assignedDriverName = 'assigned_driver_name';
  static const String assignedDriverPhone = 'assigned_driver_phone';
  static const String trackingNumber = 'tracking_number';
  static const String notes = 'notes';

  // Reviews
  static const String adminReply = 'admin_reply';
  static const String repliedBy = 'replied_by';
  static const String repliedAt = 'replied_at';
  static const String isApproved = 'is_approved';
  static const String isHidden = 'is_hidden';

  // Payments & Shipping Zones & Flash Sales
  static const String methodCode = 'method_code';
  static const String accountName = 'account_name';
  static const String accountNumber = 'account_number';
  static const String instructionsAr = 'instructions_ar';
  static const String instructionsEn = 'instructions_en';
  static const String requiresReceipt = 'requires_receipt';
  static const String governorate = 'governorate';
  static const String district = 'district';
  static const String shippingFee = 'shipping_fee';
  static const String freeShippingThreshold = 'free_shipping_threshold';
  static const String estimatedDaysMin = 'estimated_days_min';
  static const String estimatedDaysMax = 'estimated_days_max';
  static const String startsAt = 'starts_at';
  static const String endsAt = 'ends_at';
  static const String flashPrice = 'flash_price';
  static const String stockLimit = 'stock_limit';
  static const String soldCount = 'sold_count';

  // Chat & Notifications & Settings
  static const String conversationId = 'conversation_id';
  static const String senderId = 'sender_id';
  static const String receiverId = 'receiver_id';
  static const String content = 'content';
  static const String messageType = 'message_type';
  static const String attachmentUrl = 'attachment_url';
  static const String unreadCustomerCount = 'unread_customer_count';
  static const String unreadAdminCount = 'unread_admin_count';
  static const String lastMessagePreview = 'last_message_preview';
  static const String lastMessageAt = 'last_message_at';
  static const String type = 'type';
  static const String data = 'data';
  static const String isRead = 'is_read';
  static const String actionType = 'action_type';
  static const String actionId = 'action_id';
  static const String key = 'key';
  static const String value = 'value';
}
