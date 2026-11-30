import 'package:flutter_test/flutter_test.dart';
import 'package:t_store/core/supabase/supabase_config.dart';
import 'package:t_store/core/supabase/supabase_tables.dart';
import 'package:t_store/core/utils/constants/enums.dart';
import 'package:t_store/features/auth/data/models/user_model.dart';
import 'package:t_store/features/cart/data/models/cart_item_model.dart';
import 'package:t_store/features/chat/data/models/chat_message_model.dart';
import 'package:t_store/features/notifications/data/models/notification_model.dart';
import 'package:t_store/features/notifications/domain/entities/notification_entity.dart';
import 'package:t_store/features/orders/data/models/order_model.dart';
import 'package:t_store/features/personalization/data/models/address_model.dart';
import 'package:t_store/features/reviews/data/models/review_model.dart';
import 'package:t_store/features/shop/data/models/brand_model.dart';
import 'package:t_store/features/shop/data/models/category_model.dart';
import 'package:t_store/features/shop/data/models/coupon_validation_model.dart';
import 'package:t_store/features/shop/data/models/flash_sale_model.dart';
import 'package:t_store/features/shop/data/models/payment_account_model.dart';
import 'package:t_store/features/shop/data/models/product_model.dart';
import 'package:t_store/features/shop/data/models/shipping_zone_model.dart';
import 'package:t_store/features/shop/data/models/store_settings_model.dart';

void main() {
  group('Dashboard <-> TStore 100% Schema, Enum, Class & RPC Alignment', () {
    test('SupabaseTables, SupabaseRpcs, and Buckets match SQL migration', () {
      expect(SupabaseTables.productVariations, 'product_variations');
      expect(SupabaseTables.paymentAccounts, 'payment_accounts');
      expect(SupabaseTables.shippingZones, 'shipping_zones');
      expect(SupabaseTables.couponUsages, 'coupon_usages');
      expect(SupabaseTables.orderStatusHistory, 'order_status_history');
      expect(SupabaseTables.flashSales, 'flash_sales');
      expect(SupabaseTables.flashSaleItems, 'flash_sale_items');
      expect(SupabaseTables.supportConversations, 'support_conversations');
      expect(SupabaseTables.notificationCampaigns, 'notification_campaigns');
      expect(SupabaseTables.storeSettings, 'store_settings');

      expect(SupabaseRpcs.getEmailByPhone, 'get_email_by_phone');
      expect(SupabaseRpcs.validateCoupon, 'validate_coupon');
      expect(SupabaseRpcs.createOrderAtomic, 'create_order_atomic');
      expect(SupabaseRpcs.updateOrderStatus, 'update_order_status');

      expect(SupabaseConfig.paymentReceiptsBucket, 'payment-receipts');
      expect(SupabaseConfig.chatAttachmentsBucket, 'chat-attachments');
      expect(SupabaseConfig.reviewImagesBucket, 'review-images');
    });

    test('Enums match dashboard/backend/config.py constants', () {
      expect(
        OrderStatus.values.map((e) => e.dbValue).toList(),
        [
          'pending',
          'confirmed',
          'processing',
          'shipped',
          'delivered',
          'cancelled',
          'refunded',
        ],
      );
      expect(
        PaymentStatus.values.map((e) => e.dbValue).toList(),
        ['pending', 'awaiting_verification', 'paid', 'failed', 'refunded'],
      );
      expect(
        OrderSource.values.map((e) => e.dbValue).toList(),
        ['app', 'whatsapp', 'admin_manual'],
      );
      expect(
        PaymentMethods.values.map((e) => e.methodCode).toList(),
        [
          'cash',
          'kuraimi',
          'one_cash',
          'mfloos',
          'floosak',
          'jaib',
          'jawali',
          'exchange_transfer',
        ],
      );
      expect(
        UserRole.values.map((e) => e.dbValue).toList(),
        [
          'customer',
          'super_admin',
          'store_manager',
          'order_operator',
          'warehouse_staff',
          'support_agent',
        ],
      );
      expect(UserRole.customer.isStaff, false);
      expect(UserRole.storeManager.isStaff, true);
    });

    test('UserModel & AddressModel parse RBAC and GPS coordinates', () {
      final user = UserModel.fromJson({
        'id': 'u-1',
        'email': 'customer@shanza.ye',
        'role': 'customer',
        'is_blocked': true,
        'blocked_reason': 'تكرار الطلبات الوهمية',
        'last_seen_at': '2026-11-29T12:00:00Z',
      });
      expect(user.role, UserRole.customer);
      expect(user.isBlocked, true);
      expect(user.blockedReason, 'تكرار الطلبات الوهمية');
      expect(user.lastSeenAt, isNotNull);

      final addr = AddressModel.fromJson({
        'id': 'a-1',
        'user_id': 'u-1',
        'full_name': 'أحمد صالح',
        'phone': '777123456',
        'address_line1': 'شارع حدة',
        'city': 'صنعاء',
        'country': 'اليمن',
        'latitude': 15.3694,
        'longitude': 44.1910,
      });
      expect(addr.latitude, 15.3694);
      expect(addr.longitude, 44.1910);
    });

    test('Catalog models parse bilingual fields, slug, sku, and variations', () {
      final cat = CategoryModel.fromJson({
        'id': 'c-1',
        'name': 'Electronics',
        'name_ar': 'إلكترونيات',
        'name_en': 'Electronics',
        'slug': 'electronics',
      });
      expect(cat.slug, 'electronics');
      expect(cat.localizedName('ar'), 'إلكترونيات');
      expect(cat.localizedName('en'), 'Electronics');

      final brand = BrandModel.fromJson({
        'id': 'b-1',
        'name': 'Apple',
        'name_ar': 'أبل',
        'name_en': 'Apple',
        'slug': 'apple',
      });
      expect(brand.localizedName('ar'), 'أبل');

      final prod = ProductModel.fromJson({
        'id': 'p-1',
        'sku': 'SHZ-EL-001',
        'name': 'Watch',
        'name_ar': 'ساعة ذكية',
        'name_en': 'Smart Watch',
        'price': 50000,
        'category_id': 'c-1',
        'stock': 8,
        'low_stock_threshold': 10,
        'has_variations': true,
        'images': [],
        'product_variations': [
          {
            'id': 'v-1',
            'product_id': 'p-1',
            'sku': 'SHZ-EL-001-BLK',
            'attributes': {'اللون': 'أسود'},
            'price': 55000,
            'sale_price': 48000,
            'stock': 4,
            'is_active': true,
          },
        ],
      });
      expect(prod.sku, 'SHZ-EL-001');
      expect(prod.localizedName('ar'), 'ساعة ذكية');
      expect(prod.variations.length, 1);
      expect(prod.variations.first.effectivePrice, 48000);
      expect(prod.availabilityStatus, 'كمية محدودة');

      final cartItem = CartItemModel.fromJson({
        'id': 'ci-1',
        'user_id': 'u-1',
        'product_id': 'p-1',
        'variation_id': 'v-1',
        'quantity': 2,
        'product_variations': {
          'id': 'v-1',
          'product_id': 'p-1',
          'price': 55000,
          'sale_price': 48000,
          'stock': 4,
        },
      });
      expect(cartItem.variationId, 'v-1');
      expect(cartItem.unitPrice, 48000);
      expect(cartItem.totalPrice, 96000);
    });

    test('OrderModel & AddressSnapshotModel match Dashboard schema 1:1', () {
      final order = OrderModel.fromJson({
        'id': 'o-uuid-1234',
        'order_number': 'SHZ-20261129-0007',
        'user_id': 'u-1',
        'coupon_id': 'cp-1',
        'shipping_zone_id': 'sz-1',
        'status': 'shipped',
        'subtotal': 48000,
        'shipping_cost': 1500,
        'discount': 2000,
        'total': 47500,
        'coupon_code': 'YEMEN10',
        'payment_method': 'jawali',
        'payment_status': 'awaiting_verification',
        'payment_reference': 'JWL-987654',
        'payment_receipt_url': 'u-1/receipt.jpg',
        'source': 'app',
        'assigned_driver_name': 'محمد علي',
        'assigned_driver_phone': '770001122',
        'tracking_number': 'TRK-5521',
        'shipping_address': {
          'full_name': 'عميل اختبار',
          'phone': '777000111',
          'address_line1': 'شارع الزبيري',
          'city': 'صنعاء',
          'state': 'السبعين',
          'country': 'اليمن',
        },
        'order_items': [
          {
            'id': 'oi-1',
            'order_id': 'o-uuid-1234',
            'product_id': 'p-1',
            'variation_id': 'v-1',
            'product_name': 'ساعة ذكية',
            'price': 48000,
            'quantity': 1,
          },
        ],
      });

      expect(order.displayOrderNumber, 'SHZ-20261129-0007');
      expect(order.paymentMethod, 'jawali');
      expect(order.parsedPaymentStatus, PaymentStatus.awaitingVerification);
      expect(order.trackingNumber, 'TRK-5521');
      expect(order.assignedDriverName, 'محمد علي');
      expect(order.shippingAddress?.addressLine1, 'شارع الزبيري');
      expect(order.shippingAddress?.address, 'شارع الزبيري');
      expect(order.items.first.variationId, 'v-1');
    });

    test('Dynamic Storefront models (PaymentAccount, ShippingZone, Coupon, FlashSale, Settings, Review, Notification, Chat)', () {
      final account = PaymentAccountModel.fromJson({
        'id': 'pa-1',
        'method_code': 'jawali',
        'name_ar': 'محفظة جوالي',
        'name_en': 'Jawali Wallet',
        'account_name': 'SHANZA Store',
        'account_number': '733271647',
        'requires_receipt': true,
      });
      expect(account.localizedName('ar'), 'محفظة جوالي');

      final zone = ShippingZoneModel.fromJson({
        'id': 'sz-1',
        'governorate': 'صنعاء',
        'shipping_fee': 1500,
        'free_shipping_threshold': 50000,
      });
      expect(zone.effectiveFeeForSubtotal(20000), 1500);
      expect(zone.effectiveFeeForSubtotal(55000), 0);

      final coupon = CouponValidationModel.fromJson({
        'valid': true,
        'coupon_id': 'c-1',
        'code': 'EID20',
        'discount_type': 'percentage',
        'discount_value': 20,
        'discount_amount': 4000,
      });
      expect(coupon.valid, true);
      expect(coupon.discountAmount, 4000);

      final sale = FlashSaleModel.fromJson({
        'id': 'fs-1',
        'title': 'عروض الساعات الذهبية',
        'starts_at': DateTime.now().subtract(const Duration(hours: 1)).toIso8601String(),
        'ends_at': DateTime.now().add(const Duration(hours: 5)).toIso8601String(),
        'is_active': true,
        'flash_sale_items': const [],
      });
      expect(sale.isLive, true);

      final settings = StoreSettingsModel.fromRows([
        {
          'key': 'whatsapp_support',
          'value': {'phone': '967733271647', 'enabled': true},
        },
        {
          'key': 'currency',
          'value': {'code': 'YER', 'symbol_ar': 'ر.ي', 'symbol_en': 'YER'},
        },
      ]);
      expect(settings.whatsappPhone, '967733271647');
      expect(settings.currencyCode, 'YER');

      final review = ReviewModel.fromJson({
        'id': 'r-1',
        'user_id': 'u-1',
        'product_id': 'p-1',
        'rating': 5,
        'admin_reply': 'شكراً لتقييمك!',
        'is_approved': true,
        'is_hidden': false,
      });
      expect(review.hasAdminReply, true);

      final notifPromo = NotificationModel.fromJson({
        'id': 'n-1',
        'user_id': 'u-1',
        'campaign_id': 'camp-1',
        'title': 'عرض',
        'body': 'خصم',
        'type': 'promotion',
      });
      final notifLegacy = NotificationModel.fromJson({
        'id': 'n-2',
        'user_id': 'u-1',
        'title': 'عرض',
        'body': 'خصم',
        'type': 'promo',
      });
      expect(notifPromo.type, NotificationType.promotion);
      expect(notifLegacy.type, NotificationType.promotion);
      expect(notifPromo.campaignId, 'camp-1');

      final conv = SupportConversationModel.fromJson({
        'id': 'conv-1',
        'customer_id': 'u-1',
        'unread_customer_count': 2,
        'unread_admin_count': 0,
      });
      final msg = ChatMessageModel.fromJson({
        'id': 'm-1',
        'conversation_id': 'conv-1',
        'sender_id': 'u-1',
        'receiver_id': 'admin-1',
        'content': 'مرحبا',
        'attachment_url': 'u-1/img.png',
      });
      expect(conv.unreadCustomerCount, 2);
      expect(msg.conversationId, 'conv-1');
      expect(msg.attachmentUrl, 'u-1/img.png');
    });
  });
}
