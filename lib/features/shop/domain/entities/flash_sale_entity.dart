import 'package:equatable/equatable.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';

/// Active flash sale campaign matching `public.flash_sales`.
class FlashSaleEntity extends Equatable {
  final String id;
  final String title;
  final String? description;
  final DateTime startsAt;
  final DateTime endsAt;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<FlashSaleItemEntity> items;

  const FlashSaleEntity({
    required this.id,
    required this.title,
    this.description,
    required this.startsAt,
    required this.endsAt,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
    this.items = const [],
  });

  bool get isLive {
    final now = DateTime.now().toUtc();
    return isActive &&
        !now.isBefore(startsAt.toUtc()) &&
        now.isBefore(endsAt.toUtc());
  }

  Duration get remainingDuration {
    final diff = endsAt.toUtc().difference(DateTime.now().toUtc());
    return diff.isNegative ? Duration.zero : diff;
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    startsAt,
    endsAt,
    isActive,
    createdAt,
    updatedAt,
    items,
  ];
}

/// Product offer within a flash sale matching `public.flash_sale_items`.
class FlashSaleItemEntity extends Equatable {
  final String id;
  final String flashSaleId;
  final String productId;
  final double flashPrice;
  final int? stockLimit;
  final int soldCount;
  final int sortOrder;
  final ProductEntity? product;

  const FlashSaleItemEntity({
    required this.id,
    required this.flashSaleId,
    required this.productId,
    required this.flashPrice,
    this.stockLimit,
    this.soldCount = 0,
    this.sortOrder = 0,
    this.product,
  });

  double get discountPercentage {
    final originalPrice = product?.price ?? 0;
    if (originalPrice <= 0 || flashPrice >= originalPrice) return 0;
    return ((originalPrice - flashPrice) / originalPrice) * 100;
  }

  @override
  List<Object?> get props => [
    id,
    flashSaleId,
    productId,
    flashPrice,
    stockLimit,
    soldCount,
    sortOrder,
    product,
  ];
}
