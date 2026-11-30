import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:t_store/features/cart/data/models/cart_item_model.dart';
import 'package:t_store/features/cart/domain/entities/cart_item_entity.dart';

class GuestCartLocalDataSource {
  static const String guestCartKey = 'GUEST_CART_ITEMS_KEY';

  Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  Future<List<CartItemEntity>> getItems() async {
    final prefs = await _prefs;
    final jsonString = prefs.getString(guestCartKey);
    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }

    try {
      final list = jsonDecode(jsonString) as List<dynamic>;
      return list
          .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveItem(CartItemModel item) async {
    final prefs = await _prefs;
    final current = await getItems();
    final updated = List<CartItemEntity>.from(current);

    final existingIndex = updated.indexWhere(
      (e) => e.productId == item.productId,
    );

    if (existingIndex != -1) {
      final existing = updated[existingIndex];
      final newQuantity = existing.quantity + item.quantity;
      updated[existingIndex] = CartItemModel(
        id: existing.id,
        userId: 'guest',
        productId: existing.productId,
        quantity: newQuantity,
        selectedAttributes: item.selectedAttributes ?? existing.selectedAttributes,
        createdAt: existing.createdAt,
        updatedAt: DateTime.now(),
        product: item.product ?? existing.product,
      );
    } else {
      updated.insert(0, item);
    }

    final rawList = updated.map((e) {
      return {
        'id': e.id,
        'user_id': 'guest',
        'product_id': e.productId,
        'quantity': e.quantity,
        'selected_attributes': e.selectedAttributes,
        'created_at': e.createdAt?.toIso8601String(),
        'updated_at': e.updatedAt?.toIso8601String(),
        if (e.product != null)
          'products': {
            'id': e.product!.id,
            'name': e.product!.name,
            'description': e.product!.description,
            'price': e.product!.price,
            'sale_price': e.product!.salePrice,
            'category_id': e.product!.categoryId,
            'brand_id': e.product!.brandId,
            'stock': e.product!.stock,
            'thumbnail': e.product!.thumbnail,
            'images': e.product!.images,
            'rating': e.product!.rating,
            'reviews_count': e.product!.reviewsCount,
            'is_featured': e.product!.isFeatured,
            'is_active': e.product!.isActive,
            'attributes': e.product!.attributes,
          },
      };
    }).toList();

    await prefs.setString(guestCartKey, jsonEncode(rawList));
  }

  Future<CartItemEntity?> updateQuantity(String cartItemId, int quantity) async {
    final prefs = await _prefs;
    final current = await getItems();
    final updated = List<CartItemEntity>.from(current);

    final index = updated.indexWhere((e) => e.id == cartItemId);
    if (index == -1) return null;

    if (quantity <= 0) {
      updated.removeAt(index);
    } else {
      final item = updated[index];
      updated[index] = CartItemModel(
        id: item.id,
        userId: 'guest',
        productId: item.productId,
        quantity: quantity,
        selectedAttributes: item.selectedAttributes,
        createdAt: item.createdAt,
        updatedAt: DateTime.now(),
        product: item.product,
      );
    }

    final rawList = updated.map((e) {
      return {
        'id': e.id,
        'user_id': 'guest',
        'product_id': e.productId,
        'quantity': e.quantity,
        'selected_attributes': e.selectedAttributes,
        'created_at': e.createdAt?.toIso8601String(),
        'updated_at': e.updatedAt?.toIso8601String(),
        if (e.product != null)
          'products': {
            'id': e.product!.id,
            'name': e.product!.name,
            'description': e.product!.description,
            'price': e.product!.price,
            'sale_price': e.product!.salePrice,
            'category_id': e.product!.categoryId,
            'brand_id': e.product!.brandId,
            'stock': e.product!.stock,
            'thumbnail': e.product!.thumbnail,
            'images': e.product!.images,
            'rating': e.product!.rating,
            'reviews_count': e.product!.reviewsCount,
            'is_featured': e.product!.isFeatured,
            'is_active': e.product!.isActive,
            'attributes': e.product!.attributes,
          },
      };
    }).toList();

    await prefs.setString(guestCartKey, jsonEncode(rawList));
    return index < updated.length ? updated[index] : null;
  }

  Future<void> removeItem(String cartItemId) async {
    final prefs = await _prefs;
    final current = await getItems();
    final updated = current.where((e) => e.id != cartItemId).toList();

    final rawList = updated.map((e) {
      return {
        'id': e.id,
        'user_id': 'guest',
        'product_id': e.productId,
        'quantity': e.quantity,
        'selected_attributes': e.selectedAttributes,
        'created_at': e.createdAt?.toIso8601String(),
        'updated_at': e.updatedAt?.toIso8601String(),
        if (e.product != null)
          'products': {
            'id': e.product!.id,
            'name': e.product!.name,
            'description': e.product!.description,
            'price': e.product!.price,
            'sale_price': e.product!.salePrice,
            'category_id': e.product!.categoryId,
            'brand_id': e.product!.brandId,
            'stock': e.product!.stock,
            'thumbnail': e.product!.thumbnail,
            'images': e.product!.images,
            'rating': e.product!.rating,
            'reviews_count': e.product!.reviewsCount,
            'is_featured': e.product!.isFeatured,
            'is_active': e.product!.isActive,
            'attributes': e.product!.attributes,
          },
      };
    }).toList();

    await prefs.setString(guestCartKey, jsonEncode(rawList));
  }

  Future<void> clear() async {
    final prefs = await _prefs;
    await prefs.remove(guestCartKey);
  }
}
