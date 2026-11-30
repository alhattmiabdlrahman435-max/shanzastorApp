import 'package:equatable/equatable.dart';
import 'package:t_store/features/shop/domain/entities/product_variation_entity.dart';

class ProductEntity extends Equatable {
  final String id;
  final String? sku;
  final String name;
  final String? nameAr;
  final String? nameEn;
  final String? description;
  final String? descriptionAr;
  final String? descriptionEn;
  final double price;
  final double? salePrice;
  final String categoryId;
  final String? brandId;
  final int stock;
  final int lowStockThreshold;
  final bool hasVariations;
  final List<String> images;
  final String? thumbnail;
  final double rating;
  final int reviewsCount;
  final bool isFeatured;
  final bool isActive;
  final Map<String, dynamic>? attributes;
  final List<ProductVariationEntity> variations;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Joined data
  final String? categoryName;
  final String? categoryNameAr;
  final String? categoryNameEn;
  final String? brandName;
  final String? brandNameAr;
  final String? brandNameEn;

  const ProductEntity({
    required this.id,
    this.sku,
    required this.name,
    this.nameAr,
    this.nameEn,
    this.description,
    this.descriptionAr,
    this.descriptionEn,
    required this.price,
    this.salePrice,
    required this.categoryId,
    this.brandId,
    required this.stock,
    this.lowStockThreshold = 5,
    this.hasVariations = false,
    required this.images,
    this.thumbnail,
    this.rating = 0.0,
    this.reviewsCount = 0,
    this.isFeatured = false,
    this.isActive = true,
    this.attributes,
    this.variations = const [],
    this.createdAt,
    this.updatedAt,
    this.categoryName,
    this.categoryNameAr,
    this.categoryNameEn,
    this.brandName,
    this.brandNameAr,
    this.brandNameEn,
  });

  String localizedName(String localeCode) {
    if (localeCode.toLowerCase().startsWith('ar')) {
      return (nameAr != null && nameAr!.trim().isNotEmpty) ? nameAr! : name;
    }
    return (nameEn != null && nameEn!.trim().isNotEmpty) ? nameEn! : name;
  }

  String? localizedDescription(String localeCode) {
    if (localeCode.toLowerCase().startsWith('ar')) {
      return (descriptionAr != null && descriptionAr!.trim().isNotEmpty)
          ? descriptionAr
          : description;
    }
    return (descriptionEn != null && descriptionEn!.trim().isNotEmpty)
        ? descriptionEn
        : description;
  }

  double get discountPercentage {
    if (salePrice == null || salePrice! >= price) return 0;
    return ((price - salePrice!) / price) * 100;
  }

  bool get hasDiscount => salePrice != null && salePrice! < price;

  double get effectivePrice => salePrice ?? price;

  bool get isInStock {
    if (hasVariations && variations.isNotEmpty) {
      return variations.any((v) => v.isInStock);
    }
    return stock > 0;
  }

  String get availabilityStatus {
    if (stock <= 0) return 'غير متوفر';
    if (stock <= lowStockThreshold) return 'كمية محدودة';
    return 'متوفر';
  }

  @override
  List<Object?> get props => [
    id,
    sku,
    name,
    nameAr,
    nameEn,
    description,
    descriptionAr,
    descriptionEn,
    price,
    salePrice,
    categoryId,
    brandId,
    stock,
    lowStockThreshold,
    hasVariations,
    images,
    thumbnail,
    rating,
    reviewsCount,
    isFeatured,
    isActive,
    attributes,
    variations,
    createdAt,
    updatedAt,
  ];

  ProductEntity copyWith({
    String? id,
    String? sku,
    String? name,
    String? nameAr,
    String? nameEn,
    String? description,
    String? descriptionAr,
    String? descriptionEn,
    double? price,
    double? salePrice,
    String? categoryId,
    String? brandId,
    int? stock,
    int? lowStockThreshold,
    bool? hasVariations,
    List<String>? images,
    String? thumbnail,
    double? rating,
    int? reviewsCount,
    bool? isFeatured,
    bool? isActive,
    Map<String, dynamic>? attributes,
    List<ProductVariationEntity>? variations,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? categoryName,
    String? categoryNameAr,
    String? categoryNameEn,
    String? brandName,
    String? brandNameAr,
    String? brandNameEn,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      description: description ?? this.description,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      price: price ?? this.price,
      salePrice: salePrice ?? this.salePrice,
      categoryId: categoryId ?? this.categoryId,
      brandId: brandId ?? this.brandId,
      stock: stock ?? this.stock,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
      hasVariations: hasVariations ?? this.hasVariations,
      images: images ?? this.images,
      thumbnail: thumbnail ?? this.thumbnail,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      isFeatured: isFeatured ?? this.isFeatured,
      isActive: isActive ?? this.isActive,
      attributes: attributes ?? this.attributes,
      variations: variations ?? this.variations,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      categoryName: categoryName ?? this.categoryName,
      categoryNameAr: categoryNameAr ?? this.categoryNameAr,
      categoryNameEn: categoryNameEn ?? this.categoryNameEn,
      brandName: brandName ?? this.brandName,
      brandNameAr: brandNameAr ?? this.brandNameAr,
      brandNameEn: brandNameEn ?? this.brandNameEn,
    );
  }
}
