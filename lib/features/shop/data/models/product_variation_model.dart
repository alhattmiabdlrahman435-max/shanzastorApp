import 'package:t_store/core/widgets/app_cached_image.dart';
import 'package:t_store/features/shop/domain/entities/product_variation_entity.dart';

class ProductVariationModel extends ProductVariationEntity {
  const ProductVariationModel({
    required super.id,
    required super.productId,
    super.sku,
    super.attributes,
    required super.price,
    super.salePrice,
    required super.stock,
    super.imageUrl,
    super.isActive,
    super.createdAt,
    super.updatedAt,
  });

  factory ProductVariationModel.fromJson(Map<String, dynamic> json) {
    final rawImage = json['image_url'] as String?;
    return ProductVariationModel(
      id: json['id'] as String,
      productId: json['product_id'] as String,
      sku: json['sku'] as String?,
      attributes: json['attributes'] != null
          ? Map<String, dynamic>.from(json['attributes'] as Map)
          : const {},
      price: (json['price'] as num).toDouble(),
      salePrice: json['sale_price'] != null
          ? (json['sale_price'] as num).toDouble()
          : null,
      stock: json['stock'] as int? ?? 0,
      imageUrl:
          rawImage != null ? AppCachedImage.sanitizeImageUrl(rawImage) : null,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product_id': productId,
      'sku': sku,
      'attributes': attributes,
      'price': price,
      'sale_price': salePrice,
      'stock': stock,
      'image_url': imageUrl,
      'is_active': isActive,
    };
  }
}
