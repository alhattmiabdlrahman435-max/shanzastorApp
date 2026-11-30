import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:t_store/core/supabase/supabase_exception.dart';
import 'package:t_store/core/supabase/supabase_service.dart';
import 'package:t_store/core/supabase/supabase_tables.dart';
import 'package:t_store/features/cart/data/data_sources/guest_cart_local_data_source.dart';
import 'package:t_store/features/cart/data/models/cart_item_model.dart';
import 'package:t_store/features/cart/domain/entities/cart_item_entity.dart';
import 'package:t_store/features/cart/domain/repositories/cart_repository.dart';
import 'package:t_store/features/shop/data/models/product_model.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';

class CartRepositoryImpl implements CartRepository {
  final SupabaseService supabaseService;
  final GuestCartLocalDataSource guestCartDataSource;

  CartRepositoryImpl({
    required this.supabaseService,
    GuestCartLocalDataSource? guestCartDataSource,
  }) : guestCartDataSource =
           guestCartDataSource ?? GuestCartLocalDataSource();

  String get _userId => supabaseService.currentUser?.id ?? '';

  static const String _cartSelect =
      '*, products(*, categories(name, name_ar, name_en), brands(name, name_ar, name_en), product_variations(*)), product_variations(*)';

  bool _sameAttributes(
    Map<String, dynamic>? a,
    Map<String, dynamic>? b,
  ) {
    final normA = a == null || a.isEmpty ? null : jsonEncode(Map.fromEntries(a.entries.toList()..sort((x, y) => x.key.compareTo(y.key))));
    final normB = b == null || b.isEmpty ? null : jsonEncode(Map.fromEntries(b.entries.toList()..sort((x, y) => x.key.compareTo(y.key))));
    return normA == normB;
  }

  Future<Map<String, dynamic>?> _findMatchingRemoteItem({
    required String productId,
    String? variationId,
    Map<String, dynamic>? selectedAttributes,
  }) async {
    var query = supabaseService.client
        .from(SupabaseTables.cartItems)
        .select()
        .eq(SupabaseColumns.userId, _userId)
        .eq(SupabaseColumns.productId, productId);

    final candidates = List<Map<String, dynamic>>.from(await query as List);
    for (final row in candidates) {
      final rowVar = row[SupabaseColumns.variationId] as String?;
      final rowAttrs = row[SupabaseColumns.selectedAttributes] as Map<String, dynamic>?;
      if (rowVar == variationId && _sameAttributes(rowAttrs, selectedAttributes)) {
        return row;
      }
    }
    return null;
  }

  Future<void> _syncGuestCartToRemote() async {
    if (_userId.isEmpty) return;
    try {
      final guestItems = await guestCartDataSource.getItems();
      if (guestItems.isEmpty) return;

      for (final item in guestItems) {
        final existing = await _findMatchingRemoteItem(
          productId: item.productId,
          variationId: item.variationId,
          selectedAttributes: item.selectedAttributes,
        );

        if (existing != null) {
          final newQty = (existing[SupabaseColumns.quantity] as int) + item.quantity;
          await supabaseService.client
              .from(SupabaseTables.cartItems)
              .update({SupabaseColumns.quantity: newQty})
              .eq(SupabaseColumns.id, existing[SupabaseColumns.id]);
        } else {
          await supabaseService.client.from(SupabaseTables.cartItems).insert({
            SupabaseColumns.userId: _userId,
            SupabaseColumns.productId: item.productId,
            if (item.variationId != null)
              SupabaseColumns.variationId: item.variationId,
            SupabaseColumns.quantity: item.quantity,
            SupabaseColumns.selectedAttributes: item.selectedAttributes,
          });
        }
      }
      await guestCartDataSource.clear();
    } catch (_) {
      // Sync failure is non-blocking
    }
  }

  @override
  Future<Either<String, List<CartItemEntity>>> getCartItems() async {
    try {
      if (_userId.isEmpty) {
        final items = await guestCartDataSource.getItems();
        return Right(items);
      }

      await _syncGuestCartToRemote();

      final response = await supabaseService.client
          .from(SupabaseTables.cartItems)
          .select(_cartSelect)
          .eq(SupabaseColumns.userId, _userId)
          .order(SupabaseColumns.createdAt, ascending: false);

      final items = (response as List)
          .map((json) => CartItemModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return Right(items);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, CartItemEntity>> addToCart({
    required String productId,
    String? variationId,
    required int quantity,
    Map<String, dynamic>? selectedAttributes,
  }) async {
    try {
      if (_userId.isEmpty) {
        ProductEntity? product;
        try {
          final prodRes = await supabaseService.client
              .from(SupabaseTables.products)
              .select(
                '*, categories(name, name_ar, name_en), brands(name, name_ar, name_en), product_variations(*)',
              )
              .eq(SupabaseColumns.id, productId)
              .maybeSingle();
          if (prodRes != null) {
            product = ProductModel.fromJson(prodRes);
          }
        } catch (_) {}

        final matchedVariation = variationId != null && product != null
            ? product.variations.where((v) => v.id == variationId).firstOrNull
            : null;

        final guestItem = CartItemModel(
          id: 'guest_${DateTime.now().millisecondsSinceEpoch}_$productId',
          userId: 'guest',
          productId: productId,
          variationId: variationId,
          quantity: quantity,
          selectedAttributes: selectedAttributes,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          product: product,
          variation: matchedVariation,
        );

        await guestCartDataSource.saveItem(guestItem);
        return Right(guestItem);
      }

      // Authenticated user: Check if exact product + variation + attributes already exists
      final existing = await _findMatchingRemoteItem(
        productId: productId,
        variationId: variationId,
        selectedAttributes: selectedAttributes,
      );

      if (existing != null) {
        final newQuantity = (existing[SupabaseColumns.quantity] as int) + quantity;
        final response = await supabaseService.client
            .from(SupabaseTables.cartItems)
            .update({SupabaseColumns.quantity: newQuantity})
            .eq(SupabaseColumns.id, existing[SupabaseColumns.id])
            .select(_cartSelect)
            .single();

        return Right(CartItemModel.fromJson(response));
      }

      final response = await supabaseService.client
          .from(SupabaseTables.cartItems)
          .insert({
            SupabaseColumns.userId: _userId,
            SupabaseColumns.productId: productId,
            if (variationId != null) SupabaseColumns.variationId: variationId,
            SupabaseColumns.quantity: quantity,
            SupabaseColumns.selectedAttributes: selectedAttributes,
          })
          .select(_cartSelect)
          .single();

      return Right(CartItemModel.fromJson(response));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, CartItemEntity>> updateCartItem({
    required String cartItemId,
    required int quantity,
  }) async {
    try {
      if (quantity <= 0) {
        return await removeFromCart(cartItemId).then(
          (result) => result.fold(
            (error) => Left(error),
            (_) => const Left('تم إزالة المنتج من السلة'),
          ),
        );
      }

      if (_userId.isEmpty) {
        final updated = await guestCartDataSource.updateQuantity(
          cartItemId,
          quantity,
        );
        if (updated != null) {
          return Right(updated);
        }
        return const Left('العنصر غير موجود في السلة');
      }

      final response = await supabaseService.client
          .from(SupabaseTables.cartItems)
          .update({SupabaseColumns.quantity: quantity})
          .eq(SupabaseColumns.id, cartItemId)
          .select(_cartSelect)
          .single();

      return Right(CartItemModel.fromJson(response));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, void>> removeFromCart(String cartItemId) async {
    try {
      if (_userId.isEmpty) {
        await guestCartDataSource.removeItem(cartItemId);
        return const Right(null);
      }

      await supabaseService.client
          .from(SupabaseTables.cartItems)
          .delete()
          .eq(SupabaseColumns.id, cartItemId);

      return const Right(null);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, void>> clearCart() async {
    try {
      await guestCartDataSource.clear();

      if (_userId.isNotEmpty) {
        await supabaseService.client
            .from(SupabaseTables.cartItems)
            .delete()
            .eq(SupabaseColumns.userId, _userId);
      }

      return const Right(null);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Stream<List<CartItemEntity>> get cartStream {
    if (_userId.isEmpty) {
      return Stream.fromFuture(guestCartDataSource.getItems());
    }

    return supabaseService.client
        .from(SupabaseTables.cartItems)
        .stream(primaryKey: ['id'])
        .eq(SupabaseColumns.userId, _userId)
        .asyncMap((data) async {
          final result = await getCartItems();
          return result.fold((_) => <CartItemEntity>[], (items) => items);
        });
  }
}
