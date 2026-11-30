import 'package:dartz/dartz.dart';
import 'package:t_store/features/shop/domain/entities/coupon_validation_entity.dart';
import 'package:t_store/features/shop/domain/entities/flash_sale_entity.dart';
import 'package:t_store/features/shop/domain/entities/payment_account_entity.dart';
import 'package:t_store/features/shop/domain/entities/shipping_zone_entity.dart';
import 'package:t_store/features/shop/domain/entities/store_settings_entity.dart';

/// Shared dynamic configuration repository fed by SHANZA Dashboard.
abstract class StorefrontConfigRepository {
  Future<Either<String, List<PaymentAccountEntity>>> getActivePaymentAccounts();

  Future<Either<String, List<ShippingZoneEntity>>> getActiveShippingZones();

  Future<Either<String, CouponValidationEntity>> validateCoupon({
    required String code,
    required double subtotal,
  });

  Future<Either<String, FlashSaleEntity?>> getActiveFlashSale();

  Future<Either<String, StoreSettingsEntity>> getStoreSettings();
}
