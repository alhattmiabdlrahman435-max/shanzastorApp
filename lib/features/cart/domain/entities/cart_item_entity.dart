import 'package:equatable/equatable.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/domain/entities/product_variation_entity.dart';

class CartItemEntity extends Equatable {
  final String id;
  final String userId;
  final String productId;
  final String? variationId;
  final int quantity;
  final Map<String, dynamic>? selectedAttributes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Joined data
  final ProductEntity? product;
  final ProductVariationEntity? variation;

  const CartItemEntity({
    required this.id,
    required this.userId,
    required this.productId,
    this.variationId,
    required this.quantity,
    this.selectedAttributes,
    this.createdAt,
    this.updatedAt,
    this.product,
    this.variation,
  });

  double get unitPrice {
    if (variation != null) return variation!.effectivePrice;
    return product?.effectivePrice ?? 0;
  }

  double get totalPrice => unitPrice * quantity;

  @override
  List<Object?> get props => [
    id,
    userId,
    productId,
    variationId,
    quantity,
    selectedAttributes,
    createdAt,
    updatedAt,
  ];

  CartItemEntity copyWith({
    String? id,
    String? userId,
    String? productId,
    String? variationId,
    int? quantity,
    Map<String, dynamic>? selectedAttributes,
    DateTime? createdAt,
    DateTime? updatedAt,
    ProductEntity? product,
    ProductVariationEntity? variation,
  }) {
    return CartItemEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      productId: productId ?? this.productId,
      variationId: variationId ?? this.variationId,
      quantity: quantity ?? this.quantity,
      selectedAttributes: selectedAttributes ?? this.selectedAttributes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      product: product ?? this.product,
      variation: variation ?? this.variation,
    );
  }
}
