import 'package:t_store/core/widgets/app_cached_image.dart';
import 'package:t_store/features/shop/data/models/product_variation_model.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    super.sku,
    required super.name,
    super.nameAr,
    super.nameEn,
    super.description,
    super.descriptionAr,
    super.descriptionEn,
    required super.price,
    super.salePrice,
    required super.categoryId,
    super.brandId,
    required super.stock,
    super.lowStockThreshold,
    super.hasVariations,
    required super.images,
    super.thumbnail,
    super.rating,
    super.reviewsCount,
    super.isFeatured,
    super.isActive,
    super.attributes,
    super.variations,
    super.createdAt,
    super.updatedAt,
    super.categoryName,
    super.categoryNameAr,
    super.categoryNameEn,
    super.brandName,
    super.brandNameAr,
    super.brandNameEn,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final rawVariations = json['product_variations'];
    final variations = rawVariations is List
        ? rawVariations
              .whereType<Map<String, dynamic>>()
              .map(ProductVariationModel.fromJson)
              .where((v) => v.isActive)
              .toList()
        : const <ProductVariationModel>[];

    final categoryMap = json['categories'] as Map<String, dynamic>?;
    final brandMap = json['brands'] as Map<String, dynamic>?;

    final fallbackName = json['name'] as String? ??
        json['name_ar'] as String? ??
        json['name_en'] as String? ??
        '';

    return ProductModel(
      id: json['id'] as String,
      sku: json['sku'] as String?,
      name: fallbackName,
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      description: json['description'] as String?,
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
      price: (json['price'] as num).toDouble(),
      salePrice: json['sale_price'] != null
          ? (json['sale_price'] as num).toDouble()
          : null,
      categoryId: json['category_id'] as String,
      brandId: json['brand_id'] as String?,
      stock: json['stock'] as int? ?? 0,
      lowStockThreshold: json['low_stock_threshold'] as int? ?? 5,
      hasVariations:
          json['has_variations'] as bool? ?? variations.isNotEmpty,
      images: json['images'] != null
          ? (json['images'] as List)
                .map((e) => AppCachedImage.sanitizeImageUrl(e.toString()))
                .toList()
          : <String>[],
      thumbnail: json['thumbnail'] != null
          ? AppCachedImage.sanitizeImageUrl(json['thumbnail'] as String)
          : null,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewsCount: json['reviews_count'] as int? ?? 0,
      isFeatured: json['is_featured'] as bool? ?? false,
      isActive: json['is_active'] as bool? ?? true,
      attributes: json['attributes'] as Map<String, dynamic>?,
      variations: variations,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      categoryName: categoryMap?['name'] as String?,
      categoryNameAr: categoryMap?['name_ar'] as String?,
      categoryNameEn: categoryMap?['name_en'] as String?,
      brandName: brandMap?['name'] as String?,
      brandNameAr: brandMap?['name_ar'] as String?,
      brandNameEn: brandMap?['name_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sku': sku,
      'name': name,
      'name_ar': nameAr,
      'name_en': nameEn,
      'description': description,
      'description_ar': descriptionAr,
      'description_en': descriptionEn,
      'price': price,
      'sale_price': salePrice,
      'category_id': categoryId,
      'brand_id': brandId,
      'stock': stock,
      'low_stock_threshold': lowStockThreshold,
      'has_variations': hasVariations,
      'images': images,
      'thumbnail': thumbnail,
      'rating': rating,
      'reviews_count': reviewsCount,
      'is_featured': isFeatured,
      'is_active': isActive,
      'attributes': attributes,
    };
  }

  factory ProductModel.fromEntity(ProductEntity entity) {
    return ProductModel(
      id: entity.id,
      sku: entity.sku,
      name: entity.name,
      nameAr: entity.nameAr,
      nameEn: entity.nameEn,
      description: entity.description,
      descriptionAr: entity.descriptionAr,
      descriptionEn: entity.descriptionEn,
      price: entity.price,
      salePrice: entity.salePrice,
      categoryId: entity.categoryId,
      brandId: entity.brandId,
      stock: entity.stock,
      lowStockThreshold: entity.lowStockThreshold,
      hasVariations: entity.hasVariations,
      images: entity.images,
      thumbnail: entity.thumbnail,
      rating: entity.rating,
      reviewsCount: entity.reviewsCount,
      isFeatured: entity.isFeatured,
      isActive: entity.isActive,
      attributes: entity.attributes,
      variations: entity.variations,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      categoryName: entity.categoryName,
      categoryNameAr: entity.categoryNameAr,
      categoryNameEn: entity.categoryNameEn,
      brandName: entity.brandName,
      brandNameAr: entity.brandNameAr,
      brandNameEn: entity.brandNameEn,
    );
  }
}
