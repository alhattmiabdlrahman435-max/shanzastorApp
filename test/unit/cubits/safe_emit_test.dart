import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/domain/usecases/get_product_by_id_usecase.dart';
import 'package:t_store/features/shop/domain/usecases/get_products_usecase.dart';
import 'package:t_store/features/shop/domain/usecases/search_products_usecase.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:dartz/dartz.dart';

class _MockGetProductsUsecase extends Mock implements GetProductsUsecase {}
class _MockGetProductByIdUsecase extends Mock implements GetProductByIdUsecase {}
class _MockSearchProductsUsecase extends Mock implements SearchProductsUsecase {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      GetProductsParams(page: 0, limit: 20),
    );
  });

  test('ProductsCubit does not throw StateError if async response returns after cubit is closed', () async {
    final mockGetProducts = _MockGetProductsUsecase();
    final mockGetById = _MockGetProductByIdUsecase();
    final mockSearch = _MockSearchProductsUsecase();

    final cubit = ProductsCubit(
      getProductsUsecase: mockGetProducts,
      getProductByIdUsecase: mockGetById,
      searchProductsUsecase: mockSearch,
    );

    // Simulate delayed response that arrives after close
    when(() => mockGetProducts(any())).thenAnswer((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      return const Right<String, List<ProductEntity>>([]);
    });

    // Start getProducts
    final future = cubit.getProducts();

    // Cubit is closed while request is in-flight (e.g. navigation / hot restart)
    await cubit.close();

    // Await completion - should complete safely without throwing StateError
    expect(future, completes);
  });
}
