import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mocktail/mocktail.dart';
import 'package:t_store/core/common/widgets/navigation_menu.dart';
import 'package:t_store/core/cubits/banner_carousel_slider_cubit_cubit/banner_carousel_slider_cubit.dart';
import 'package:t_store/core/cubits/navigation_menu_cubit/navigation_menu_cubit.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/theme/app_theme.dart';
import 'package:t_store/core/theme/theme_cubit.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/widgets/app_widgets.dart';
import 'package:t_store/features/auth/domain/entities/user_entity.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/auth/presentation/logic/on_boarding/on_boarding_cubit.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';
import 'package:t_store/features/auth/presentation/views/on_boarding/on_boarding_view.dart';
import 'package:t_store/features/auth/presentation/views/password_configuration/forget_password_view.dart';
import 'package:t_store/features/auth/presentation/views/password_configuration/reset_password_view.dart';
import 'package:t_store/features/auth/presentation/views/signup/sign_up_view.dart';
import 'package:t_store/features/auth/presentation/views/signup/verify_email_view.dart';
import 'package:t_store/features/cart/domain/entities/cart_item_entity.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_state.dart';
import 'package:t_store/features/notifications/domain/entities/notification_entity.dart';
import 'package:t_store/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:t_store/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:t_store/features/notifications/presentation/views/notifications_view.dart';
import 'package:t_store/features/orders/domain/entities/order_entity.dart';
import 'package:t_store/features/orders/presentation/cubit/orders_cubit.dart';
import 'package:t_store/features/orders/presentation/cubit/orders_state.dart';
import 'package:t_store/features/personalization/domain/entities/address_entity.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_cubit.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_state.dart';
import 'package:t_store/features/personalization/presentation/cubit/profile_cubit.dart';
import 'package:t_store/features/personalization/presentation/cubit/profile_state.dart';
import 'package:t_store/features/personalization/presentation/views/add_new_addresses_view.dart';
import 'package:t_store/features/personalization/presentation/views/profile_view.dart';
import 'package:t_store/features/personalization/presentation/views/settings_view.dart';
import 'package:t_store/features/personalization/presentation/views/user_addresses_view.dart';
import 'package:t_store/features/personalization/presentation/widgets/legal_and_policies_section.dart';
import 'package:t_store/features/reviews/domain/entities/review_entity.dart';
import 'package:t_store/features/reviews/presentation/cubit/reviews_cubit.dart';
import 'package:t_store/features/reviews/presentation/cubit/reviews_state.dart';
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
import 'package:t_store/features/shop/presentation/views/all_brands_view.dart';
import 'package:t_store/features/shop/presentation/views/all_products_view.dart';
import 'package:t_store/features/shop/presentation/views/brand_products_view.dart';
import 'package:t_store/features/shop/presentation/views/cart_view.dart';
import 'package:t_store/features/shop/presentation/views/checkout_view.dart';
import 'package:t_store/features/shop/presentation/views/home_view.dart';
import 'package:t_store/features/shop/presentation/views/orders_view.dart';
import 'package:t_store/features/shop/presentation/views/product_details_view.dart';
import 'package:t_store/features/shop/presentation/views/product_reviews_view.dart';
import 'package:t_store/features/shop/presentation/views/store_view.dart';
import 'package:t_store/features/shop/presentation/views/sub_category_view.dart';
import 'package:t_store/features/shop/presentation/views/wishlist_view.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_state.dart';
import 'package:t_store/l10n/app_localizations.dart';

class _MockAuthCubit extends Mock implements AuthCubit {}

class _MockProductsCubit extends Mock implements ProductsCubit {}

class _MockCategoriesCubit extends Mock implements CategoriesCubit {}

class _MockBrandsCubit extends Mock implements BrandsCubit {}

class _MockBannersCubit extends Mock implements BannersCubit {}

class _MockCartCubit extends Mock implements CartCubit {}

class _MockWishlistCubit extends Mock implements WishlistCubit {}

class _MockOrdersCubit extends Mock implements OrdersCubit {}

class _MockAddressesCubit extends Mock implements AddressesCubit {}

class _MockProfileCubit extends Mock implements ProfileCubit {}

class _MockReviewsCubit extends Mock implements ReviewsCubit {}

class _MockNotificationsCubit extends Mock implements NotificationsCubit {}

void main() {
  late _MockAuthCubit mockAuthCubit;
  late _MockProductsCubit mockProductsCubit;
  late _MockCategoriesCubit mockCategoriesCubit;
  late _MockBrandsCubit mockBrandsCubit;
  late _MockBannersCubit mockBannersCubit;
  late _MockCartCubit mockCartCubit;
  late _MockWishlistCubit mockWishlistCubit;
  late _MockOrdersCubit mockOrdersCubit;
  late _MockAddressesCubit mockAddressesCubit;
  late _MockProfileCubit mockProfileCubit;
  late _MockReviewsCubit mockReviewsCubit;
  late _MockNotificationsCubit mockNotificationsCubit;

  final sampleUser = UserEntity(
    id: 'user-123456789',
    email: 'ahmed@example.com',
    fullName: 'أحمد العتيبي',
    phone: '+966501234567',
    createdAt: DateTime(2026, 3, 15),
  );

  final sampleProduct = ProductEntity(
    id: 'prod-1',
    name: 'حذاء رياضي كلاسيكي مريح للجري والتمارين اليومية',
    description: 'تصميم حديث وخفيف الوزن لدعم القدم طوال اليوم.',
    price: 350,
    salePrice: 280,
    categoryId: 'cat-1',
    brandId: 'brand-1',
    stock: 4,
    images: const [TImages.productImage5],
    thumbnail: TImages.productImage5,
    rating: 4.8,
    reviewsCount: 15,
    isFeatured: true,
    isActive: true,
    attributes: const {
      'colors': ['أزرق', 'أسود'],
      'sizes': ['41', '42', '43'],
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
    addressLine1: 'طريق الملك فهد',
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
    subtotal: 560,
    shippingCost: 0,
    discount: 0,
    total: 560,
    paymentMethod: 'cash',
    createdAt: DateTime(2026, 3, 20),
    items: [
      OrderItemEntity(
        id: 'oi-1',
        orderId: 'order-987654321',
        productId: sampleProduct.id,
        productName: sampleProduct.name,
        price: 280,
        quantity: 2,
      ),
    ],
  );

  final sampleReview = ReviewEntity(
    id: 'rev-1',
    userId: sampleUser.id,
    productId: sampleProduct.id,
    rating: 5,
    title: 'منتج ممتاز جداً',
    comment: 'الجودة عالية ومريح جداً في المشي.',
    isVerifiedPurchase: true,
    userName: 'سارة محمد',
    createdAt: DateTime(2026, 4, 2),
  );

  final sampleNotification = NotificationEntity(
    id: 'notif-1',
    userId: sampleUser.id,
    title: 'تم شحن طلبك',
    body: 'الطلب رقم #98765432 في طريقه إليك الآن.',
    type: NotificationType.order,
    isRead: false,
    createdAt: DateTime(2026, 4, 5),
  );

  setUpAll(() async {
    await initializeDateFormatting('ar');
    await initializeDateFormatting('en');
    intl.Intl.defaultLocale = 'ar';
  });

  setUp(() async {
    await sl.reset();

    mockAuthCubit = _MockAuthCubit();
    mockProductsCubit = _MockProductsCubit();
    mockCategoriesCubit = _MockCategoriesCubit();
    mockBrandsCubit = _MockBrandsCubit();
    mockBannersCubit = _MockBannersCubit();
    mockCartCubit = _MockCartCubit();
    mockWishlistCubit = _MockWishlistCubit();
    mockOrdersCubit = _MockOrdersCubit();
    mockAddressesCubit = _MockAddressesCubit();
    mockProfileCubit = _MockProfileCubit();
    mockReviewsCubit = _MockReviewsCubit();
    mockNotificationsCubit = _MockNotificationsCubit();

    when(() => mockAuthCubit.state).thenReturn(AuthAuthenticated(sampleUser));
    when(
      () => mockAuthCubit.stream,
    ).thenAnswer((_) => const Stream<AuthState>.empty());
    when(
      () => mockAuthCubit.signIn(
        phone: any(named: 'phone'),
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => mockAuthCubit.signUp(
        email: any(named: 'email'),
        password: any(named: 'password'),
        fullName: any(named: 'fullName'),
        phone: any(named: 'phone'),
      ),
    ).thenAnswer((_) async {});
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
    when(() => mockCartCubit.totalPrice).thenReturn(560);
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
    when(
      () => mockAddressesCubit.deleteAddress(any()),
    ).thenAnswer((_) async {});
    when(() => mockAddressesCubit.close()).thenAnswer((_) async {});

    when(() => mockProfileCubit.state).thenReturn(ProfileLoaded(sampleUser));
    when(
      () => mockProfileCubit.stream,
    ).thenAnswer((_) => const Stream<ProfileState>.empty());
    when(() => mockProfileCubit.getProfile()).thenAnswer((_) async {});
    when(() => mockProfileCubit.close()).thenAnswer((_) async {});

    when(() => mockReviewsCubit.state).thenReturn(
      ReviewsLoaded(
        reviews: [sampleReview],
        stats: const ProductReviewStats(
          averageRating: 4.8,
          totalReviews: 15,
          ratingDistribution: {5: 12, 4: 3},
        ),
      ),
    );
    when(
      () => mockReviewsCubit.stream,
    ).thenAnswer((_) => const Stream<ReviewsState>.empty());
    when(
      () => mockReviewsCubit.getProductReviews(any()),
    ).thenAnswer((_) async {});
    when(() => mockReviewsCubit.close()).thenAnswer((_) async {});

    when(() => mockNotificationsCubit.state).thenReturn(
      NotificationsLoaded(notifications: [sampleNotification], unreadCount: 1),
    );
    when(
      () => mockNotificationsCubit.stream,
    ).thenAnswer((_) => const Stream<NotificationsState>.empty());
    when(
      () => mockNotificationsCubit.getNotifications(),
    ).thenAnswer((_) async {});
    when(() => mockNotificationsCubit.close()).thenAnswer((_) async {});

    sl.registerFactory<NavigationMenuCubit>(() => NavigationMenuCubit());
    sl.registerFactory<ProductsCubit>(() => mockProductsCubit);
    sl.registerFactory<OrdersCubit>(() => mockOrdersCubit);
    sl.registerFactory<AddressesCubit>(() => mockAddressesCubit);
    sl.registerFactory<ProfileCubit>(() => mockProfileCubit);
    sl.registerFactory<ReviewsCubit>(() => mockReviewsCubit);
    sl.registerFactory<NotificationsCubit>(() => mockNotificationsCubit);
  });

  tearDown(() async {
    await sl.reset();
  });

  Widget buildApp(
    Widget home, {
    ThemeMode themeMode = ThemeMode.light,
    double textScale = 1.0,
  }) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
        BlocProvider<AuthCubit>.value(value: mockAuthCubit),
        BlocProvider<ProductsCubit>.value(value: mockProductsCubit),
        BlocProvider<CategoriesCubit>.value(value: mockCategoriesCubit),
        BlocProvider<BrandsCubit>.value(value: mockBrandsCubit),
        BlocProvider<BannersCubit>.value(value: mockBannersCubit),
        BlocProvider<CartCubit>.value(value: mockCartCubit),
        BlocProvider<WishlistCubit>.value(value: mockWishlistCubit),
        BlocProvider<OnBoardingCubit>(create: (_) => OnBoardingCubit()),
        BlocProvider<BannerCarouselSliderCubit>(
          create: (_) => BannerCarouselSliderCubit(),
        ),
      ],
      child: MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeMode,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: home,
      ),
    );
  }

  group('Design System Tokens & ThemeCubit', () {
    test('light theme matches mandated Yemeni Design System color tokens', () {
      final light = AppTheme.lightTheme;
      expect(light.scaffoldBackgroundColor, const Color(0xFFFAF8F3));
      expect(light.colorScheme.primary, const Color(0xFF654321));
      expect(light.colorScheme.onSurface, const Color(0xFF252525));
      expect(light.colorScheme.error, const Color(0xFFD64545));
      expect(AppColors.success, const Color(0xFF27865B));
      expect(AppColors.warning, const Color(0xFFC39A45));
      expect(AppColors.borderLight, const Color(0xFFEAE5DC));
    });

    test(
      'light and dark themes apply bundled GoogleSans and GretaArabic fonts globally',
      () {
        for (final theme in [AppTheme.lightTheme, AppTheme.darkTheme]) {
          expect(theme.textTheme.displayLarge?.fontFamily, 'GoogleSans');
          expect(theme.textTheme.displayLarge?.fontFamilyFallback, [
            'GretaArabic',
          ]);
          expect(theme.textTheme.headlineMedium?.fontFamily, 'GoogleSans');
          expect(theme.textTheme.bodyMedium?.fontFamily, 'GoogleSans');
          expect(theme.textTheme.bodyMedium?.fontFamilyFallback, [
            'GretaArabic',
          ]);
          expect(theme.textTheme.labelSmall?.fontFamily, 'GoogleSans');
        }
      },
    );

    test(
      'light and dark themes apply bundled GoogleSans and GretaArabic fonts globally',
      () {
        for (final theme in [AppTheme.lightTheme, AppTheme.darkTheme]) {
          expect(theme.textTheme.displayLarge?.fontFamily, 'GoogleSans');
          expect(theme.textTheme.displayLarge?.fontFamilyFallback, [
            'GretaArabic',
          ]);
          expect(theme.textTheme.headlineMedium?.fontFamily, 'GoogleSans');
          expect(theme.textTheme.bodyMedium?.fontFamily, 'GoogleSans');
          expect(theme.textTheme.bodyMedium?.fontFamilyFallback, [
            'GretaArabic',
          ]);
          expect(theme.textTheme.labelSmall?.fontFamily, 'GoogleSans');
        }
      },
    );

    test('dark theme provides distinct non-inverted dark surfaces', () {
      final dark = AppTheme.darkTheme;
      expect(dark.brightness, Brightness.dark);
      expect(dark.scaffoldBackgroundColor, AppColors.backgroundDark);
      expect(dark.colorScheme.surface, AppColors.surfaceDark);
      expect(dark.colorScheme.primary, AppColors.primaryDarkMode);
    });

    test('ThemeCubit updates theme mode', () async {
      final cubit = ThemeCubit();
      expect(cubit.state, ThemeMode.system);
      await cubit.setThemeMode(ThemeMode.dark);
      expect(cubit.state, ThemeMode.dark);
      await cubit.setThemeMode(ThemeMode.light);
      expect(cubit.state, ThemeMode.light);
      await cubit.close();
    });
  });

  group('Shared Design System Components', () {
    testWidgets(
      'AppButton prevents double taps while loading and AppIconButton enforces >=44x44 touch target',
      (tester) async {
        var tapped = 0;

        await tester.pumpWidget(
          buildApp(
            AppScaffold(
              body: Column(
                children: [
                  AppButton.primary(
                    label: 'حفظ',
                    isLoading: true,
                    onPressed: () => tapped++,
                  ),
                  AppIconButton(
                    icon: Iconsax.heart,
                    tooltip: 'المفضلة',
                    size: 20, // Smaller request must clamp to minTouchTarget
                    onPressed: () => tapped++,
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.tap(find.byType(ElevatedButton));
        expect(tapped, 0);

        final iconButtonSize = tester.getSize(find.byType(AppIconButton));
        expect(
          iconButtonSize.width,
          greaterThanOrEqualTo(AppSpacing.minTouchTarget),
        );
        expect(
          iconButtonSize.height,
          greaterThanOrEqualTo(AppSpacing.minTouchTarget),
        );
      },
    );

    testWidgets(
      'AppErrorState invokes retry and AppTextField toggles password visibility',
      (tester) async {
        var retried = false;

        await tester.pumpWidget(
          buildApp(
            AppScaffold(
              body: Column(
                children: [
                  AppTextField(labelText: 'كلمة المرور', isPassword: true),
                  AppErrorState(
                    message: 'تعذر الاتصال',
                    onRetry: () => retried = true,
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.tap(find.byIcon(Iconsax.eye_slash));
        await tester.pump();
        expect(find.byIcon(Iconsax.eye), findsOneWidget);

        await tester.tap(find.text('إعادة المحاولة'));
        expect(retried, isTrue);
      },
    );

    testWidgets(
      'AppStatusBadge and AppStatCard render semantic icons and values cleanly',
      (tester) async {
        await tester.pumpWidget(
          buildApp(
            const AppScaffold(
              body: Column(
                children: [
                  AppStatusBadge(
                    label: 'مكتمل',
                    tone: AppBadgeTone.success,
                    icon: Iconsax.tick_circle,
                  ),
                  AppStatCard(label: 'الطلبات', value: '12', icon: Iconsax.box),
                ],
              ),
            ),
          ),
        );

        expect(find.text('مكتمل'), findsOneWidget);
        expect(find.byIcon(Iconsax.tick_circle), findsOneWidget);
        expect(find.text('12'), findsOneWidget);
        expect(find.text('الطلبات'), findsOneWidget);
      },
    );
  });

  group('Navigation State Preservation & Confirmation Dialogs', () {
    testWidgets(
      'AppTabBar renders HIG glass pill, filled icons, badges, and adapts compact vs regular',
      (tester) async {
        int tappedIndex = -1;

        const items = [
          AppTabBarItem(
            icon: Iconsax.home,
            selectedIcon: Iconsax.home_15,
            label: 'الرئيسية',
          ),
          AppTabBarItem(
            icon: Iconsax.shop,
            selectedIcon: Iconsax.shop5,
            label: 'المتجر',
            showAttentionBadge: true,
          ),
          AppTabBarItem(
            icon: Iconsax.heart,
            selectedIcon: Iconsax.heart5,
            label: 'المفضلة',
          ),
          AppTabBarItem(
            icon: Iconsax.user,
            selectedIcon: CupertinoIcons.person_fill,
            label: 'حسابي',
            badgeCount: 5,
          ),
        ];

        // Compact phone width (<600) with 1.35x text scaling
        tester.view.physicalSize = const Size(375, 667);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          buildApp(
            Scaffold(
              extendBody: true,
              body: const SizedBox.expand(),
              bottomNavigationBar: AppTabBar(
                items: items,
                selectedIndex: 0,
                onSelected: (index) => tappedIndex = index,
              ),
            ),
            textScale: 1.35,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(BackdropFilter), findsOneWidget);
        expect(find.byIcon(Iconsax.home_15), findsOneWidget);
        expect(find.text('5'), findsOneWidget);
        expect(find.text('!'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('المتجر'));
        expect(tappedIndex, 1);

        // Regular width (>=600) side-by-side layout in dark mode
        tester.view.physicalSize = const Size(768, 1024);
        await tester.pumpWidget(
          buildApp(
            Scaffold(
              extendBody: true,
              body: const SizedBox.expand(),
              bottomNavigationBar: AppTabBar(
                items: items,
                selectedIndex: 3,
                onSelected: (index) => tappedIndex = index,
              ),
            ),
            themeMode: ThemeMode.dark,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byIcon(CupertinoIcons.person_fill), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'NavigationMenu uses IndexedStack, AppTabBar, and unread badge',
      (tester) async {
        await tester.pumpWidget(
          MultiBlocProvider(
            providers: [
              BlocProvider<NavigationMenuCubit>(
                create: (_) => NavigationMenuCubit(),
              ),
              BlocProvider<NotificationsCubit>.value(
                value: mockNotificationsCubit,
              ),
            ],
            child: buildApp(const NavigationMenu()),
          ),
        );
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.byType(IndexedStack), findsOneWidget);
        expect(find.byType(AppTabBar), findsOneWidget);
        expect(find.byIcon(Iconsax.home_15), findsOneWidget);
        expect(
          find.descendant(of: find.byType(AppTabBar), matching: find.text('1')),
          findsOneWidget,
        );

        await tester.tap(find.text('التصنيفات'));
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(IndexedStack), findsOneWidget);
        expect(find.byType(StoreView), findsOneWidget);
        expect(find.byIcon(Iconsax.category5), findsOneWidget);

        await tester.tap(find.text('حسابي'));
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byIcon(CupertinoIcons.person_fill), findsOneWidget);
      },
    );

    testWidgets(
      'LoginView signs in with phone number without email or social login',
      (tester) async {
        when(() => mockAuthCubit.state).thenReturn(AuthUnauthenticated());

        await tester.pumpWidget(buildApp(const LoginView()));
        await tester.pumpAndSettle();

        expect(find.text('رقم الجوال'), findsOneWidget);
        expect(find.text('البريد الإلكتروني'), findsNothing);
        expect(find.text('أو سجّل الدخول عبر'), findsNothing);
        expect(find.byTooltip('Google'), findsNothing);
        expect(find.byTooltip('Facebook'), findsNothing);
        expect(find.byIcon(Iconsax.call), findsOneWidget);

        await tester.enterText(
          find.widgetWithText(TextFormField, 'رقم الجوال'),
          '٠٥٠ ١٢٣ ٤٥٦٧',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'كلمة المرور'),
          'Secret@123',
        );
        await tester.tap(find.widgetWithText(ElevatedButton, 'تسجيل الدخول'));
        await tester.pump();

        verify(
          () =>
              mockAuthCubit.signIn(phone: '0501234567', password: 'Secret@123'),
        ).called(1);
      },
    );

    testWidgets(
      'SignUpView removes email and social signup and registers with phone number',
      (tester) async {
        when(() => mockAuthCubit.state).thenReturn(AuthUnauthenticated());

        await tester.pumpWidget(buildApp(const SignUpView()));
        await tester.pumpAndSettle();

        expect(find.text('البريد الإلكتروني'), findsNothing);
        expect(find.text('أو أنشئ حساباً عبر'), findsNothing);
        expect(find.byTooltip('Google'), findsNothing);
        expect(find.byTooltip('Facebook'), findsNothing);
        expect(find.text('رقم الجوال'), findsOneWidget);

        await tester.enterText(
          find.widgetWithText(TextFormField, 'الاسم الأول'),
          'أحمد',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'اسم العائلة'),
          'العتيبي',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'رقم الجوال'),
          '0501234567',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'العنوان'),
          'الرياض',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'كلمة المرور'),
          'Secret@123',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'تأكيد كلمة المرور'),
          'Secret@123',
        );
        final submitButton = find.widgetWithText(ElevatedButton, 'إنشاء حساب');
        await tester.ensureVisible(submitButton);
        await tester.tap(submitButton);
        await tester.pump();

        verify(
          () => mockAuthCubit.signUp(
            password: 'Secret@123',
            fullName: 'أحمد العتيبي',
            phone: '0501234567',
          ),
        ).called(1);
      },
    );

    testWidgets('UserAddressesView asks confirmation before deleting address', (
      tester,
    ) async {
      await tester.pumpWidget(buildApp(const UserAddressesView()));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Iconsax.trash));
      await tester.pumpAndSettle();

      expect(find.text('حذف العنوان'), findsOneWidget);
      verifyNever(() => mockAddressesCubit.deleteAddress(any()));

      await tester.tap(find.text('نعم'));
      await tester.pumpAndSettle();

      verify(
        () => mockAddressesCubit.deleteAddress(sampleAddress.id),
      ).called(1);
    });

    testWidgets(
      'LegalAndPoliciesSection renders privacy policy, terms and conditions, and about app',
      (tester) async {
        await tester.pumpWidget(
          buildApp(
            const Scaffold(
              body: SingleChildScrollView(child: LegalAndPoliciesSection()),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('السياسات والأحكام'), findsOneWidget);
        expect(find.text('سياسة الخصوصية'), findsOneWidget);
        expect(find.text('الشروط والأحكام'), findsOneWidget);
        expect(find.text('عن التطبيق'), findsOneWidget);

        // Tap privacy policy to open modal sheet
        await tester.tap(find.text('سياسة الخصوصية'));
        await tester.pumpAndSettle();
        expect(find.text('جمع واستخدام البيانات الضرورية'), findsOneWidget);

        // Close modal sheet
        await tester.tap(find.text('حسناً، فهمت ذلك'));
        await tester.pumpAndSettle();
        expect(find.text('جمع واستخدام البيانات الضرورية'), findsNothing);

        // Tap terms to open modal sheet
        await tester.tap(find.text('الشروط والأحكام'));
        await tester.pumpAndSettle();
        expect(find.text('شروط الحساب والاستخدام العادل'), findsOneWidget);

        // Close modal sheet
        await tester.tap(find.text('حسناً، فهمت ذلك'));
        await tester.pumpAndSettle();
        expect(find.text('شروط الحساب والاستخدام العادل'), findsNothing);

        // Tap about app to open modal sheet
        await tester.tap(find.text('عن التطبيق'));
        await tester.pumpAndSettle();
        expect(find.text('متجر TStore'), findsOneWidget);
        expect(find.text('Silicon Apex'), findsOneWidget);

        // Close about app sheet
        await tester.tap(find.text('إغلاق النافذة'));
        await tester.pumpAndSettle();
        expect(find.text('متجر TStore'), findsNothing);
      },
    );
  });

  group('Responsive Multi-Screen, Text Scaling & Dark Mode Audits', () {
    final screens = <(String name, Widget widget)>[
      ('OnBoardingView', const OnBoardingView()),
      ('LoginView', const LoginView()),
      ('SignUpView', const SignUpView()),
      ('VerifyEmailView', const VerifyEmailView(email: 'ahmed@example.com')),
      ('ForgetPasswordView', const ForgetPasswordView()),
      (
        'ResetPasswordView',
        const ResetPasswordView(email: 'ahmed@example.com'),
      ),
      ('HomeView', const HomeView()),
      ('StoreView', const StoreView()),
      ('WishlistView', const WishlistView()),
      ('AllProductsView', const AllProductsView()),
      ('AllBrandsView', const AllBrandsView()),
      ('BrandProductsView', const BrandProductsView(brand: sampleBrand)),
      ('SubCategoryView', const SubCategoryView(category: sampleCategory)),
      ('ProductDetailsView', ProductDetailsView(product: sampleProduct)),
      ('ProductReviewsView', ProductReviewsView(product: sampleProduct)),
      ('CartView', const CartView()),
      ('CheckoutView', const CheckoutView()),
      ('OrdersView', const OrdersView()),
      ('NotificationsView', const NotificationsView()),
      ('SettingsView', const SettingsView()),
      ('ProfileView', const ProfileView()),
      ('UserAddressesView', const UserAddressesView()),
      ('AddNewAddressesView', const AddNewAddressesView()),
    ];

    testWidgets(
      'renders all screens on compact phone (375x667) with 1.35x text scale in light mode without overflow',
      (tester) async {
        tester.view.physicalSize = const Size(375, 667);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        for (final (name, widget) in screens) {
          await tester.pumpWidget(
            buildApp(widget, themeMode: ThemeMode.light, textScale: 1.35),
          );
          await tester.pump(const Duration(milliseconds: 100));
          expect(
            tester.takeException(),
            isNull,
            reason: 'Unexpected exception/overflow on $name (375x667 @ 1.35x)',
          );
        }
      },
    );

    testWidgets(
      'renders all screens on wide phone (430x932) in dark mode without overflow',
      (tester) async {
        tester.view.physicalSize = const Size(430, 932);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final origOnError = FlutterError.onError;
        FlutterError.onError = (details) {
          // ignore: avoid_print
          print('EXACT OVERFLOW CAUSE: ${details.toString()}');
          origOnError?.call(details);
        };
        addTearDown(() => FlutterError.onError = origOnError);

        for (final (name, widget) in screens) {
          await tester.pumpWidget(
            buildApp(widget, themeMode: ThemeMode.dark, textScale: 1.0),
          );
          await tester.pump(const Duration(milliseconds: 100));
          expect(
            tester.takeException(),
            isNull,
            reason: 'Unexpected exception/overflow on $name (430x932 dark)',
          );
        }
      },
    );
  });
}
