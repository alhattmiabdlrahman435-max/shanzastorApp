import 'package:dartz/dartz.dart';
import 'package:t_store/core/supabase/supabase_config.dart';
import 'package:t_store/core/supabase/supabase_exception.dart';
import 'package:t_store/core/supabase/supabase_service.dart';
import 'package:t_store/core/supabase/supabase_tables.dart';
import 'package:t_store/features/orders/data/models/order_model.dart';
import 'package:t_store/features/orders/domain/entities/order_entity.dart';
import 'package:t_store/features/orders/domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final SupabaseService supabaseService;

  OrderRepositoryImpl({required this.supabaseService});

  String get _userId => supabaseService.currentUser?.id ?? '';

  @override
  Future<Either<String, List<OrderEntity>>> getOrders() async {
    try {
      if (_userId.isEmpty) {
        return const Left('يرجى تسجيل الدخول أولاً');
      }

      final response = await supabaseService.client
          .from(SupabaseTables.orders)
          .select('*, order_items(*)')
          .eq(SupabaseColumns.userId, _userId)
          .order(SupabaseColumns.createdAt, ascending: false);

      final orders = (response as List)
          .map((json) => OrderModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return Right(orders);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, OrderEntity>> getOrderById(String id) async {
    try {
      final response = await supabaseService.client
          .from(SupabaseTables.orders)
          .select('*, order_items(*)')
          .eq(SupabaseColumns.id, id)
          .single();

      return Right(OrderModel.fromJson(response));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, String>> uploadPaymentReceipt({
    required String fileName,
    required List<int> fileBytes,
  }) async {
    try {
      if (_userId.isEmpty) {
        return const Left('يرجى تسجيل الدخول أولاً');
      }
      final safeName = fileName.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
      final path =
          '$_userId/${DateTime.now().millisecondsSinceEpoch}_$safeName';
      final ext = safeName.toLowerCase();
      final contentType = ext.endsWith('.png') ? 'image/png' : 'image/jpeg';

      final storedPath = await supabaseService.uploadPrivateFile(
        SupabaseConfig.paymentReceiptsBucket,
        path,
        fileBytes,
        contentType: contentType,
      );
      return Right(storedPath);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, OrderEntity>> createOrder({
    required String addressId,
    required List<CreateOrderItemParams> items,
    required String paymentMethod,
    String? couponCode,
    String? notes,
    double shippingCost = 0,
    double discount = 0,
    String? shippingZoneId,
    String? paymentReference,
    String? paymentReceiptUrl,
    String? receiptFileName,
    List<int>? receiptFileBytes,
  }) async {
    try {
      if (_userId.isEmpty) {
        return const Left('يرجى تسجيل الدخول أولاً');
      }

      String? resolvedReceiptUrl = paymentReceiptUrl;
      if ((resolvedReceiptUrl == null || resolvedReceiptUrl.isEmpty) &&
          receiptFileBytes != null &&
          receiptFileBytes.isNotEmpty) {
        final uploadRes = await uploadPaymentReceipt(
          fileName: receiptFileName ?? 'receipt.jpg',
          fileBytes: receiptFileBytes,
        );
        final failed = uploadRes.fold<String?>((err) => err, (_) => null);
        if (failed != null) return Left(failed);
        resolvedReceiptUrl = uploadRes.getOrElse(() => '');
      }

      final itemsPayload = items
          .map(
            (item) => <String, dynamic>{
              SupabaseColumns.productId: item.productId,
              if (item.variationId != null)
                SupabaseColumns.variationId: item.variationId,
              'product_name': item.productName,
              'product_image': item.productImage,
              SupabaseColumns.price: item.price,
              SupabaseColumns.quantity: item.quantity,
              SupabaseColumns.selectedAttributes: item.selectedAttributes,
            },
          )
          .toList();

      final rpcResult = await supabaseService.client.rpc(
        SupabaseRpcs.createOrderAtomic,
        params: {
          'p_user_id': _userId,
          'p_address_id': addressId,
          'p_items': itemsPayload,
          'p_payment_method': paymentMethod,
          'p_coupon_code':
              (couponCode != null && couponCode.trim().isNotEmpty)
              ? couponCode.trim()
              : null,
          'p_payment_reference':
              (paymentReference != null && paymentReference.trim().isNotEmpty)
              ? paymentReference.trim()
              : null,
          'p_payment_receipt_url':
              (resolvedReceiptUrl != null &&
                  resolvedReceiptUrl.trim().isNotEmpty)
              ? resolvedReceiptUrl.trim()
              : null,
          'p_notes': notes,
          'p_shipping_zone_id': shippingZoneId,
          'p_source': OrderSource.app.dbValue,
        },
      );

      final resultMap = rpcResult is Map<String, dynamic>
          ? rpcResult
          : Map<String, dynamic>.from(rpcResult as Map);
      final orderId = resultMap['order_id'] as String?;
      if (orderId == null || orderId.isEmpty) {
        return const Left('تعذر إنشاء الطلب في الخادم');
      }

      return await getOrderById(orderId);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, OrderEntity>> cancelOrder(String orderId) async {
    try {
      await supabaseService.client.rpc(
        SupabaseRpcs.updateOrderStatus,
        params: {
          'order_uuid': orderId,
          'new_status': OrderStatus.cancelled.dbValue,
          'note_text': 'تم إلغاء الطلب بواسطة العميل',
        },
      );

      return await getOrderById(orderId);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }
}
