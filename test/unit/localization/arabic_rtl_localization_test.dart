import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mocktail/mocktail.dart';
import 'package:t_store/core/cubits/banner_carousel_slider_cubit_cubit/banner_carousel_slider_cubit.dart';
import 'package:t_store/core/cubits/navigation_menu_cubit/navigation_menu_cubit.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/utils/constants/colors.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/theme/theme.dart';
import 'package:t_store/core/utils/validators/validation.dart';
import 'package:t_store/features/auth/domain/entities/user_entity.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';
import 'package:t_store/features/cart/domain/entities/cart_item_entity.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_state.dart';
import 'package:t_store/features/orders/domain/entities/order_entity.dart';
import 'package:t_store/features/orders/presentation/cubit/orders_cubit.dart';
import 'package:t_store/features/orders/presentation/cubit/orders_state.dart';
import 'package:t_store/features/personalization/domain/entities/address_entity.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_cubit.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_state.dart';
import 'package:t_store/features/personalization/presentation/cubit/profile_cubit.dart';
import 'package:t_store/features/personalization/presentation/cubit/profile_state.dart';
import 'package:t_store/features/personalization/presentation/views/profile_view.dart';
import 'package:t_store/features/personalization/presentation/views/settings_view.dart';
import 'package:t_store/features/personalization/presentation/views/user_addresses_view.dart';
import 'package:t_store/features/shop/domain/entities/brand_entity.dart';
import 'package:t_store/features/shop/domain/entities/category_entity.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/presentation/cubit/banners_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/banners_state.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_state.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_state.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/products_state.dart';
import 'package:t_store/features/shop/presentation/views/all_products_view.dart';
import 'package:t_store/features/shop/presentation/views/cart_view.dart';
import 'package:t_store/features/shop/presentation/views/checkout_view.dart';
import 'package:t_store/features/shop/presentation/views/home_view.dart';
import 'package:t_store/features/shop/presentation/views/orders_view.dart';
import 'package:t_store/features/shop/presentation/views/product_details_view.dart';
import 'package:t_store/features/shop/presentation/views/store_view.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_state.dart';
import 'package:t_store/l10n/app_localizations.dart';

class MockAuthCubit extends Mock implements AuthCubit {}

class MockProductsCubit extends Mock implements ProductsCubit {}

class MockCategoriesCubit extends Mock implements CategoriesCubit {}

class MockBrandsCubit extends Mock implements BrandsCubit {}

class MockBannersCubit extends Mock implements BannersCubit {}

class MockCartCubit extends Mock implements CartCubit {}

class MockWishlistCubit extends Mock implements WishlistCubit {}

class MockOrdersCubit extends Mock implements OrdersCubit {}

class MockAddressesCubit extends Mock implements AddressesCubit {}

class MockProfileCubit extends Mock implements ProfileCubit {}

void main() {
  late MockAuthCubit mockAuthCubit;
  late MockProductsCubit mockProductsCubit;
  late MockCategoriesCubit mockCategoriesCubit;
  late MockBrandsCubit mockBrandsCubit;
  late MockBannersCubit mockBannersCubit;
  late MockCartCubit mockCartCubit;
  late MockWishlistCubit mockWishlistCubit;
  late MockOrdersCubit mockOrdersCubit;
  late MockAddressesCubit mockAddressesCubit;
  late MockProfileCubit mockProfileCubit;

  final sampleUser = UserEntity(
    id: 'user-123456789',
    email: 'ahmed@example.com',
    fullName: 'أحمد العتيبي',
    phone: '+966501234567',
    createdAt: DateTime(2026, 3, 15),
  );

  final sampleProduct = ProductEntity(
    id: 'prod-1',
    name: 'حذاء رياضي أزرق',
    description: 'حذاء رياضي مريح مناسب للجري والتمارين اليومية.',
    price: 300,
    salePrice: 240,
    categoryId: 'cat-1',
    brandId: 'brand-1',
    stock: 12,
    images: const [TImages.productImage5],
    thumbnail: TImages.productImage5,
    rating: 4.8,
    reviewsCount: 15,
    isFeatured: true,
    isActive: true,
    attributes: const {
      'colors': ['أزرق', 'أسود'],
      'sizes': ['41', '42'],
    },
    categoryName: 'الأحذية',
    brandName: 'نايكي',
  );

  const sampleCategory = CategoryEntity(
    id: 'cat-1',
    name: 'الأحذية',
    imageUrl: TImages.mensShoesIcon,
    isActive: true,
    sortOrder: 1,
  );

  const sampleBrand = BrandEntity(
    id: 'brand-1',
    name: 'نايكي',
    logoUrl: TImages.nikeLogo,
    isFeatured: true,
    isActive: true,
  );

  final sampleAddress = AddressEntity(
    id: 'addr-1',
    userId: sampleUser.id,
    fullName: 'أحمد العتيبي',
    phone: '+966501234567',
    addressLine1: 'شارع الملك فهد',
    city: 'الرياض',
    state: 'الرياض',
    postalCode: '12345',
    country: 'السعودية',
    isDefault: true,
  );

  final sampleCartItem = CartItemEntity(
    id: 'cart-1',
    userId: sampleUser.id,
    productId: sampleProduct.id,
    quantity: 2,
    selectedAttributes: const {'color': 'أزرق', 'size': '42'},
    product: sampleProduct,
  );

  final sampleOrder = OrderEntity(
    id: 'order-987654321',
    userId: sampleUser.id,
    addressId: sampleAddress.id,
    status: OrderStatus.processing,
    subtotal: 480,
    shippingCost: 0,
    discount: 0,
    total: 480,
    paymentMethod: 'cash',
    createdAt: DateTime(2026, 3, 20),
    items: [
      OrderItemEntity(
        id: 'oi-1',
        orderId: 'order-987654321',
        productId: sampleProduct.id,
        productName: sampleProduct.name,
        price: 240,
        quantity: 2,
      ),
    ],
  );

  setUpAll(() async {
    await initializeDateFormatting('ar');
    await initializeDateFormatting('en');
    intl.Intl.defaultLocale = 'ar';
  });

  setUp(() async {
    await sl.reset();

    mockAuthCubit = MockAuthCubit();
    mockProductsCubit = MockProductsCubit();
    mockCategoriesCubit = MockCategoriesCubit();
    mockBrandsCubit = MockBrandsCubit();
    mockBannersCubit = MockBannersCubit();
    mockCartCubit = MockCartCubit();
    mockWishlistCubit = MockWishlistCubit();
    mockOrdersCubit = MockOrdersCubit();
    mockAddressesCubit = MockAddressesCubit();
    mockProfileCubit = MockProfileCubit();

    when(() => mockAuthCubit.state).thenReturn(AuthAuthenticated(sampleUser));
    when(
      () => mockAuthCubit.stream,
    ).thenAnswer((_) => const Stream<AuthState>.empty());
    when(() => mockAuthCubit.signOut()).thenAnswer((_) async {});
    when(() => mockAuthCubit.close()).thenAnswer((_) async {});

    when(
      () => mockProductsCubit.state,
    ).thenReturn(ProductsLoaded(products: [sampleProduct]));
    when(
      () => mockProductsCubit.stream,
    ).thenAnswer((_) => const Stream<ProductsState>.empty());
    when(
      () => mockProductsCubit.getProducts(
        categoryId: any(named: 'categoryId'),
        brandId: any(named: 'brandId'),
        isFeatured: any(named: 'isFeatured'),
        sortBy: any(named: 'sortBy'),
        ascending: any(named: 'ascending'),
        refresh: any(named: 'refresh'),
      ),
    ).thenAnswer((_) async {});
    when(() => mockProductsCubit.close()).thenAnswer((_) async {});

    when(
      () => mockCategoriesCubit.state,
    ).thenReturn(const CategoriesLoaded([sampleCategory]));
    when(
      () => mockCategoriesCubit.stream,
    ).thenAnswer((_) => const Stream<CategoriesState>.empty());
    when(() => mockCategoriesCubit.getCategories()).thenAnswer((_) async {});
    when(() => mockCategoriesCubit.close()).thenAnswer((_) async {});

    when(
      () => mockBrandsCubit.state,
    ).thenReturn(const BrandsLoaded([sampleBrand]));
    when(
      () => mockBrandsCubit.stream,
    ).thenAnswer((_) => const Stream<BrandsState>.empty());
    when(() => mockBrandsCubit.getBrands()).thenAnswer((_) async {});
    when(() => mockBrandsCubit.close()).thenAnswer((_) async {});

    when(() => mockBannersCubit.state).thenReturn(const BannersLoaded([]));
    when(
      () => mockBannersCubit.stream,
    ).thenAnswer((_) => const Stream<BannersState>.empty());
    when(() => mockBannersCubit.getBanners()).thenAnswer((_) async {});
    when(() => mockBannersCubit.close()).thenAnswer((_) async {});

    when(() => mockCartCubit.state).thenReturn(CartLoaded([sampleCartItem]));
    when(
      () => mockCartCubit.stream,
    ).thenAnswer((_) => const Stream<CartState>.empty());
    when(() => mockCartCubit.itemCount).thenReturn(2);
    when(() => mockCartCubit.totalPrice).thenReturn(480);
    when(() => mockCartCubit.getCartItems()).thenAnswer((_) async {});
    when(() => mockCartCubit.close()).thenAnswer((_) async {});

    when(() => mockWishlistCubit.state).thenReturn(WishlistLoaded(const []));
    when(
      () => mockWishlistCubit.stream,
    ).thenAnswer((_) => const Stream<WishlistState>.empty());
    when(() => mockWishlistCubit.isInWishlist(any())).thenReturn(false);
    when(() => mockWishlistCubit.getWishlist()).thenAnswer((_) async {});
    when(() => mockWishlistCubit.close()).thenAnswer((_) async {});

    when(() => mockOrdersCubit.state).thenReturn(OrdersLoaded([sampleOrder]));
    when(
      () => mockOrdersCubit.stream,
    ).thenAnswer((_) => const Stream<OrdersState>.empty());
    when(() => mockOrdersCubit.getOrders()).thenAnswer((_) async {});
    when(() => mockOrdersCubit.close()).thenAnswer((_) async {});

    when(
      () => mockAddressesCubit.state,
    ).thenReturn(AddressesLoaded([sampleAddress]));
    when(
      () => mockAddressesCubit.stream,
    ).thenAnswer((_) => const Stream<AddressesState>.empty());
    when(() => mockAddressesCubit.getAddresses()).thenAnswer((_) async {});
    when(() => mockAddressesCubit.close()).thenAnswer((_) async {});

    when(() => mockProfileCubit.state).thenReturn(ProfileLoaded(sampleUser));
    when(
      () => mockProfileCubit.stream,
    ).thenAnswer((_) => const Stream<ProfileState>.empty());
    when(() => mockProfileCubit.getProfile()).thenAnswer((_) async {});
    when(() => mockProfileCubit.close()).thenAnswer((_) async {});

    sl.registerFactory<NavigationMenuCubit>(() => NavigationMenuCubit());
    sl.registerFactory<ProductsCubit>(() => mockProductsCubit);
    sl.registerFactory<OrdersCubit>(() => mockOrdersCubit);
    sl.registerFactory<AddressesCubit>(() => mockAddressesCubit);
    sl.registerFactory<ProfileCubit>(() => mockProfileCubit);
  });

  tearDown(() async {
    await sl.reset();
  });

  Widget buildLocalizedApp(Widget home) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>.value(value: mockAuthCubit),
        BlocProvider<ProductsCubit>.value(value: mockProductsCubit),
        BlocProvider<CategoriesCubit>.value(value: mockCategoriesCubit),
        BlocProvider<BrandsCubit>.value(value: mockBrandsCubit),
        BlocProvider<BannersCubit>.value(value: mockBannersCubit),
        BlocProvider<CartCubit>.value(value: mockCartCubit),
        BlocProvider<WishlistCubit>.value(value: mockWishlistCubit),
        BlocProvider<BannerCarouselSliderCubit>(
          create: (_) => BannerCarouselSliderCubit(),
        ),
      ],
      child: MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        theme: TAppTheme.lightTheme,
        home: home,
      ),
    );
  }

  group('Theme, Formatter & Validator Arabic Localization', () {
    test(
      'uses bundled GoogleSans and GretaArabic fonts and clean white scaffold theme',
      () {
        expect(TAppTheme.fontFamily, 'GoogleSans');
        expect(TAppTheme.lightTheme.scaffoldBackgroundColor, lightBackground);
        expect(
          TAppTheme.lightTheme.textTheme.headlineMedium?.fontFamily,
          'GoogleSans',
        );
        expect(
          TAppTheme.lightTheme.textTheme.headlineMedium?.fontFamilyFallback,
          contains('GretaArabic'),
        );
        expect(
          TAppTheme.lightTheme.textTheme.bodyMedium?.fontFamily,
          'GoogleSans',
        );
      },
    );

    test('formats dates, numbers, currency and discounts in Arabic', () {
      final date = DateTime(2026, 3, 15);
      expect(TFormatter.defaultLocale, 'ar');
      expect(TFormatter.defaultCurrencySymbol, 'ر.ي');
      expect(TFormatter.formatDate(date, locale: 'ar'), contains('مارس'));
      expect(TFormatter.formatCurrency(240, locale: 'ar'), '240 ر.ي');
      expect(TFormatter.formatDiscount(20, locale: 'ar'), '20%');
    });

    test('validators return Arabic error messages', () {
      expect(TValidator.validateEmail(''), 'البريد الإلكتروني مطلوب.');
      expect(TValidator.validateEmail('bad'), 'يرجى إدخال بريد إلكتروني صحيح.');
      expect(TValidator.validatePassword('123'), contains('6 أحرف'));
      expect(TValidator.validatePhoneNumber('123'), contains('رقم الجوال'));
      expect(TValidator.validatePhoneNumber('٠٥٠ ١٢٣ ٤٥٦٧'), isNull);
      expect(TValidator.normalizePhoneNumber('٠٥٠ ١٢٣-٤٥٦٧'), '0501234567');
      expect(TValidator.validateRequired(''), 'هذا الحقل مطلوب.');
    });
  });

  group('Arabic RTL Screen Rendering', () {
    testWidgets('LoginView renders Arabic labels and RTL direction', (
      tester,
    ) async {
      when(() => mockAuthCubit.state).thenReturn(AuthUnauthenticated());

      await tester.pumpWidget(buildLocalizedApp(const LoginView()));
      await tester.pumpAndSettle();

      expect(
        Directionality.of(tester.element(find.byType(LoginView))),
        TextDirection.rtl,
      );
      expect(find.text('مرحباً بعودتك،'), findsOneWidget);
      expect(find.text('رقم الجوال'), findsOneWidget);
      expect(find.text('البريد الإلكتروني'), findsNothing);
      expect(find.text('تسجيل الدخول'), findsOneWidget);
      expect(find.text('إنشاء حساب'), findsOneWidget);
      expect(find.text('الدخول كضيف'), findsOneWidget);
    });

    testWidgets(
      'HomeView and StoreView render Arabic headings and real products',
      (tester) async {
        await tester.pumpWidget(buildLocalizedApp(const HomeView()));
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.text('التصنيفات الشائعة'), findsOneWidget);
        expect(find.text('المنتجات الأعلى تقييماً'), findsOneWidget);
        expect(find.text(sampleProduct.name), findsWidgets);

        await tester.pumpWidget(buildLocalizedApp(const StoreView()));
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.text('المتجر'), findsOneWidget);
        expect(find.text('العلامات التجارية المميزة'), findsOneWidget);
        expect(find.text(sampleCategory.name), findsWidgets);
      },
    );

    testWidgets('AllProductsView renders Arabic search and sort options', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildLocalizedApp(const AllProductsView(title: 'جميع المنتجات')),
      );
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('جميع المنتجات'), findsWidgets);
      expect(find.text('الترتيب حسب'), findsOneWidget);
      expect(find.text(sampleProduct.name), findsOneWidget);
    });

    testWidgets(
      'ProductDetailsView displays localized attributes and buttons',
      (tester) async {
        await tester.pumpWidget(
          buildLocalizedApp(ProductDetailsView(product: sampleProduct)),
        );
        await tester.pumpAndSettle();

        expect(find.text(sampleProduct.name), findsOneWidget);
        expect(find.text('الحالة:'), findsOneWidget);
        expect(find.text('متوفر'), findsWidgets);
        expect(find.text('أضف إلى السلة'), findsOneWidget);
        expect(find.text('اشترِ الآن'), findsOneWidget);
        expect(find.text('الوصف'), findsOneWidget);
        expect(find.text('التقييمات (15)'), findsOneWidget);
      },
    );

    testWidgets('CartView and CheckoutView display localized cart & checkout', (
      tester,
    ) async {
      await tester.pumpWidget(buildLocalizedApp(const CartView()));
      await tester.pumpAndSettle();

      expect(find.text('سلة التسوق'), findsOneWidget);
      expect(find.text(sampleProduct.name), findsOneWidget);
      expect(find.textContaining('إتمام الشراء'), findsOneWidget);

      await tester.pumpWidget(buildLocalizedApp(const CheckoutView()));
      await tester.pumpAndSettle();

      expect(find.text('مراجعة الطلب'), findsOneWidget);
      expect(find.text('طريقة الدفع'), findsOneWidget);
      expect(find.text('عنوان التوصيل'), findsOneWidget);
      expect(find.text('الدفع عند الاستلام'), findsOneWidget);
      expect(find.text('المجموع الفرعي'), findsOneWidget);
      expect(find.text('الإجمالي الكلي'), findsOneWidget);
    });

    testWidgets('OrdersView renders localized order status, date and total', (
      tester,
    ) async {
      await tester.pumpWidget(buildLocalizedApp(const OrdersView()));
      await tester.pumpAndSettle();

      expect(find.text('طلباتي'), findsOneWidget);
      expect(find.text('قيد التجهيز'), findsOneWidget);
      expect(find.text('رقم الطلب'), findsOneWidget);
      expect(find.text('تاريخ الطلب'), findsOneWidget);
      expect(find.text('480 ر.ي'), findsOneWidget);
    });

    testWidgets(
      'SettingsView, ProfileView and UserAddressesView render Arabic content',
      (tester) async {
        await tester.pumpWidget(
          buildLocalizedApp(const Scaffold(body: SettingsView())),
        );
        await tester.pumpAndSettle();

        expect(find.text('الحساب'), findsOneWidget);
        expect(find.text('إعدادات الحساب'), findsOneWidget);
        expect(find.text('إعدادات التطبيق'), findsOneWidget);
        expect(find.text('تسجيل الخروج'), findsOneWidget);

        await tester.pumpWidget(buildLocalizedApp(const ProfileView()));
        await tester.pumpAndSettle();

        expect(find.text('الملف الشخصي'), findsOneWidget);
        expect(find.text('معلومات الحساب'), findsOneWidget);
        expect(find.text('المعلومات الشخصية'), findsOneWidget);
        expect(find.text('أحمد العتيبي'), findsOneWidget);

        await tester.pumpWidget(buildLocalizedApp(const UserAddressesView()));
        await tester.pumpAndSettle();

        expect(find.text('العناوين'), findsOneWidget);
        expect(find.text('أحمد العتيبي'), findsOneWidget);
        expect(find.textContaining('الرياض'), findsOneWidget);
      },
    );
  });
}
