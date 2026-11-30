import 'package:equatable/equatable.dart';

class ProductVariationEntity extends Equatable {
  final String id;
  final String productId;
  final String? sku;
  final Map<String, dynamic> attributes;
  final double price;
  final double? salePrice;
  final int stock;
  final String? imageUrl;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProductVariationEntity({
    required this.id,
    required this.productId,
    this.sku,
    this.attributes = const {},
    required this.price,
    this.salePrice,
    required this.stock,
    this.imageUrl,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  double get effectivePrice => salePrice ?? price;

  bool get hasDiscount => salePrice != null && salePrice! < price;

  bool get isInStock => isActive && stock > 0;

  @override
  List<Object?> get props => [
    id,
    productId,
    sku,
    attributes,
    price,
    salePrice,
    stock,
    imageUrl,
    isActive,
    createdAt,
    updatedAt,
  ];
}
