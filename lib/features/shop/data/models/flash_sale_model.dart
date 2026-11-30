import 'package:t_store/features/shop/data/models/product_model.dart';
import 'package:t_store/features/shop/domain/entities/flash_sale_entity.dart';

class FlashSaleModel extends FlashSaleEntity {
  const FlashSaleModel({
    required super.id,
    required super.title,
    super.description,
    required super.startsAt,
    required super.endsAt,
    super.isActive,
    super.createdAt,
    super.updatedAt,
    super.items,
  });

  factory FlashSaleModel.fromJson(Map<String, dynamic> json) {
    final rawItems = json['flash_sale_items'];
    final items = rawItems is List
        ? rawItems
              .whereType<Map<String, dynamic>>()
              .map(FlashSaleItemModel.fromJson)
              .toList()
        : const <FlashSaleItemModel>[];

    return FlashSaleModel(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      startsAt: DateTime.parse(json['starts_at'] as String),
      endsAt: DateTime.parse(json['ends_at'] as String),
      isActive: json['is_active'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      items: items..sort((a, b) => a.sortOrder.compareTo(b.sortOrder)),
    );
  }
}

class FlashSaleItemModel extends FlashSaleItemEntity {
  const FlashSaleItemModel({
    required super.id,
    required super.flashSaleId,
    required super.productId,
    required super.flashPrice,
    super.stockLimit,
    super.soldCount,
    super.sortOrder,
    super.product,
  });

  factory FlashSaleItemModel.fromJson(Map<String, dynamic> json) {
    final productJson = json['products'] as Map<String, dynamic>?;
    return FlashSaleItemModel(
      id: json['id'] as String,
      flashSaleId: json['flash_sale_id'] as String,
      productId: json['product_id'] as String,
      flashPrice: (json['flash_price'] as num).toDouble(),
      stockLimit: json['stock_limit'] as int?,
      soldCount: json['sold_count'] as int? ?? 0,
      sortOrder: json['sort_order'] as int? ?? 0,
      product: productJson != null ? ProductModel.fromJson(productJson) : null,
    );
  }
}
