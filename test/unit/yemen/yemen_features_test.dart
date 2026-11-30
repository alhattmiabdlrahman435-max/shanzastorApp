import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:t_store/core/network/network_connectivity_service.dart';
import 'package:t_store/core/utils/constants/yemen_locations.dart';
import 'package:t_store/core/utils/helpers/whatsapp_helper.dart';
import 'package:t_store/features/cart/data/data_sources/guest_cart_local_data_source.dart';
import 'package:t_store/features/cart/data/models/cart_item_model.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('YemenLocations Tests', () {
    test('contains primary Yemeni governorates', () {
      expect(YemenLocations.governorates, contains('صنعاء'));
      expect(YemenLocations.governorates, contains('عدن'));
      expect(YemenLocations.governorates, contains('تعز'));
      expect(YemenLocations.governorates, contains('حضرموت'));
      expect(YemenLocations.governorates, contains('إب'));
      expect(YemenLocations.governorates, contains('الحديدة'));
      expect(YemenLocations.governorates, contains('مأرب'));
      expect(YemenLocations.governorates.length, greaterThanOrEqualTo(20));
    });

    test('returns accurate districts for Sanaa and Aden', () {
      final sanaaDistricts = YemenLocations.getDistricts('صنعاء');
      expect(sanaaDistricts, contains('السبعين'));
      expect(sanaaDistricts, contains('حدة'));
      expect(sanaaDistricts, contains('التحرير'));

      final adenDistricts = YemenLocations.getDistricts('عدن');
      expect(adenDistricts, contains('كريتر (صيرة)'));
      expect(adenDistricts, contains('المنصورة'));
      expect(adenDistricts, contains('الشيخ عثمان'));
    });

    test('returns default districts for unmapped location', () {
      final unknownDistricts = YemenLocations.getDistricts('غير معروف');
      expect(unknownDistricts, isNotEmpty);
      expect(unknownDistricts.first, 'المركز / المدينة');
    });
  });

  group('TWhatsAppHelper Tests', () {
    test('builds well-structured order message for WhatsApp', () {
      const product = ProductEntity(
        id: 'prod-12345678',
        name: 'سماعات رأس لاسلكية',
        price: 25000,
        salePrice: 20000,
        categoryId: 'cat-1',
        stock: 5,
        images: [],
      );

      final message = TWhatsAppHelper.buildOrderMessage(
        productName: product.name,
        price: product.effectivePrice,
        currency: 'ر.ي',
        quantity: 2,
        selectedAttributes: {'اللون': 'أسود'},
        productId: product.id,
      );

      expect(message, contains('مرحباً SHANZA'));
      expect(message, contains('سماعات رأس لاسلكية'));
      expect(message, contains('#PROD-123'));
      expect(message, contains('20000.0 ر.ي'));
      expect(message, contains('الكمية: 2'));
      expect(message, contains('40000.0 ر.ي'));
      expect(message, contains('اللون: أسود'));
    });

    test('uses correct support phone number for Yemen WhatsApp orders', () {
      expect(TWhatsAppHelper.defaultSupportPhone, equals('967733271647'));
    });
  });

  group('GuestCartLocalDataSource Tests', () {
    late GuestCartLocalDataSource dataSource;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      dataSource = GuestCartLocalDataSource();
    });

    test('adds, updates quantity, removes, and clears guest items', () async {
      final item1 = CartItemModel(
        id: 'guest_1',
        userId: 'guest',
        productId: 'prod-1',
        quantity: 2,
        createdAt: DateTime.now(),
      );

      await dataSource.saveItem(item1);
      var items = await dataSource.getItems();
      expect(items.length, 1);
      expect(items.first.productId, 'prod-1');
      expect(items.first.quantity, 2);

      // Adding the same item should increment quantity
      await dataSource.saveItem(item1);
      items = await dataSource.getItems();
      expect(items.length, 1);
      expect(items.first.quantity, 4);

      // Updating quantity
      await dataSource.updateQuantity('guest_1', 1);
      items = await dataSource.getItems();
      expect(items.first.quantity, 1);

      // Removing item
      await dataSource.removeItem('guest_1');
      items = await dataSource.getItems();
      expect(items.isEmpty, true);

      // Clear
      await dataSource.saveItem(item1);
      await dataSource.clear();
      items = await dataSource.getItems();
      expect(items.isEmpty, true);
    });
  });

  group('NetworkConnectivityService Tests', () {
    test('initializes and provides connectivity state', () {
      final service = NetworkConnectivityService.instance;
      service.initialize();
      expect(service.isConnected, isA<bool>());
      expect(service.onConnectivityChanged, isNotNull);
    });
  });
}
