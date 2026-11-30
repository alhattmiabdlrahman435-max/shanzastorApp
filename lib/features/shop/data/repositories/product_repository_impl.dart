import 'package:dartz/dartz.dart';
import 'package:t_store/core/supabase/supabase_exception.dart';
import 'package:t_store/core/supabase/supabase_service.dart';
import 'package:t_store/core/supabase/supabase_tables.dart';
import 'package:t_store/features/shop/data/models/product_model.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final SupabaseService supabaseService;

  ProductRepositoryImpl({required this.supabaseService});

  static const String _productSelect =
      '*, categories(name, name_ar, name_en), brands(name, name_ar, name_en), product_variations(*)';

  @override
  Future<Either<String, List<ProductEntity>>> getProducts({
    int page = 0,
    int limit = 20,
    String? categoryId,
    String? brandId,
    bool? isFeatured,
    String? sortBy,
    bool ascending = true,
  }) async {
    try {
      var filterQuery = supabaseService.client
          .from(SupabaseTables.products)
          .select(_productSelect)
          .eq(SupabaseColumns.isActive, true);

      if (categoryId != null) {
        filterQuery = filterQuery.eq(SupabaseColumns.categoryId, categoryId);
      }

      if (brandId != null) {
        filterQuery = filterQuery.eq(SupabaseColumns.brandId, brandId);
      }

      if (isFeatured != null) {
        filterQuery = filterQuery.eq(SupabaseColumns.isFeatured, isFeatured);
      }

      final orderColumn = sortBy ?? SupabaseColumns.createdAt;
      final from = page * limit;
      final to = from + limit - 1;

      final response = await filterQuery
          .order(orderColumn, ascending: ascending)
          .range(from, to);

      final products = (response as List)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return Right(products);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, ProductEntity>> getProductById(String id) async {
    try {
      final response = await supabaseService.client
          .from(SupabaseTables.products)
          .select(_productSelect)
          .eq(SupabaseColumns.id, id)
          .single();

      return Right(ProductModel.fromJson(response));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, List<ProductEntity>>> searchProducts(
    String query,
  ) async {
    try {
      final q = query.trim();
      final response = await supabaseService.client
          .from(SupabaseTables.products)
          .select(_productSelect)
          .eq(SupabaseColumns.isActive, true)
          .or(
            'name.ilike.%$q%,name_ar.ilike.%$q%,name_en.ilike.%$q%,sku.ilike.%$q%,description.ilike.%$q%,description_ar.ilike.%$q%,description_en.ilike.%$q%',
          )
          .limit(50);

      final products = (response as List)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return Right(products);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, List<ProductEntity>>> getProductsByCategory(
    String categoryId,
  ) async {
    try {
      final response = await supabaseService.client
          .from(SupabaseTables.products)
          .select(_productSelect)
          .eq(SupabaseColumns.isActive, true)
          .eq(SupabaseColumns.categoryId, categoryId)
          .order(SupabaseColumns.createdAt, ascending: false);

      final products = (response as List)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return Right(products);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, List<ProductEntity>>> getProductsByBrand(
    String brandId,
  ) async {
    try {
      final response = await supabaseService.client
          .from(SupabaseTables.products)
          .select(_productSelect)
          .eq(SupabaseColumns.isActive, true)
          .eq(SupabaseColumns.brandId, brandId)
          .order(SupabaseColumns.createdAt, ascending: false);

      final products = (response as List)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return Right(products);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, List<ProductEntity>>> getFeaturedProducts() async {
    try {
      final response = await supabaseService.client
          .from(SupabaseTables.products)
          .select(_productSelect)
          .eq(SupabaseColumns.isActive, true)
          .eq(SupabaseColumns.isFeatured, true)
          .order(SupabaseColumns.createdAt, ascending: false)
          .limit(20);

      final products = (response as List)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return Right(products);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }
}
