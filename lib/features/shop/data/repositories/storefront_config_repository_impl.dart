import 'package:dartz/dartz.dart';
import 'package:t_store/core/supabase/supabase_exception.dart';
import 'package:t_store/core/supabase/supabase_service.dart';
import 'package:t_store/core/supabase/supabase_tables.dart';
import 'package:t_store/core/utils/helpers/whatsapp_helper.dart';
import 'package:t_store/features/shop/data/models/coupon_validation_model.dart';
import 'package:t_store/features/shop/data/models/flash_sale_model.dart';
import 'package:t_store/features/shop/data/models/payment_account_model.dart';
import 'package:t_store/features/shop/data/models/shipping_zone_model.dart';
import 'package:t_store/features/shop/data/models/store_settings_model.dart';
import 'package:t_store/features/shop/domain/entities/coupon_validation_entity.dart';
import 'package:t_store/features/shop/domain/entities/flash_sale_entity.dart';
import 'package:t_store/features/shop/domain/entities/payment_account_entity.dart';
import 'package:t_store/features/shop/domain/entities/shipping_zone_entity.dart';
import 'package:t_store/features/shop/domain/entities/store_settings_entity.dart';
import 'package:t_store/features/shop/domain/repositories/storefront_config_repository.dart';

class StorefrontConfigRepositoryImpl implements StorefrontConfigRepository {
  final SupabaseService supabaseService;

  StorefrontConfigRepositoryImpl({required this.supabaseService});

  @override
  Future<Either<String, List<PaymentAccountEntity>>>
      getActivePaymentAccounts() async {
    try {
      final response = await supabaseService.client
          .from(SupabaseTables.paymentAccounts)
          .select()
          .eq(SupabaseColumns.isActive, true)
          .order(SupabaseColumns.sortOrder, ascending: true);

      final accounts = (response as List)
          .map((e) => PaymentAccountModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return Right(accounts);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, List<ShippingZoneEntity>>>
      getActiveShippingZones() async {
    try {
      final response = await supabaseService.client
          .from(SupabaseTables.shippingZones)
          .select()
          .eq(SupabaseColumns.isActive, true)
          .order(SupabaseColumns.governorate, ascending: true);

      final zones = (response as List)
          .map((e) => ShippingZoneModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return Right(zones);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, CouponValidationEntity>> validateCoupon({
    required String code,
    required double subtotal,
  }) async {
    try {
      final userId = supabaseService.currentUser?.id;
      final res = await supabaseService.client.rpc(
        SupabaseRpcs.validateCoupon,
        params: {
          'code_input': code.trim(),
          'user_uuid': userId,
          'subtotal_input': subtotal,
        },
      );

      if (res is Map<String, dynamic>) {
        return Right(CouponValidationModel.fromJson(res));
      }
      if (res is Map) {
        return Right(
          CouponValidationModel.fromJson(Map<String, dynamic>.from(res)),
        );
      }
      return const Right(
        CouponValidationEntity(valid: false, reason: 'استجابة غير صالحة'),
      );
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, FlashSaleEntity?>> getActiveFlashSale() async {
    try {
      final nowIso = DateTime.now().toUtc().toIso8601String();
      final response = await supabaseService.client
          .from(SupabaseTables.flashSales)
          .select(
            '*, flash_sale_items(*, products(*, categories(name, name_ar, name_en), brands(name, name_ar, name_en), product_variations(*)))',
          )
          .eq(SupabaseColumns.isActive, true)
          .lte(SupabaseColumns.startsAt, nowIso)
          .gt(SupabaseColumns.endsAt, nowIso)
          .order(SupabaseColumns.endsAt, ascending: true)
          .limit(1)
          .maybeSingle();

      if (response == null) return const Right(null);
      return Right(FlashSaleModel.fromJson(response));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, StoreSettingsEntity>> getStoreSettings() async {
    try {
      final response = await supabaseService.client
          .from(SupabaseTables.storeSettings)
          .select('key, value');

      final rows = List<Map<String, dynamic>>.from(response as List);
      final parsed = StoreSettingsModel.fromRows(rows);
      TWhatsAppHelper.updateDefaultSupportPhone(parsed.whatsappPhone);
      return Right(parsed);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }
}
