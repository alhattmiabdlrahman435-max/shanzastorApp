import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';
import 'package:t_store/core/cubits/banner_carousel_slider_cubit_cubit/banner_carousel_slider_cubit.dart';
import 'package:t_store/core/cubits/navigation_menu_cubit/navigation_menu_cubit.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/usecases/usecase.dart';
import 'package:t_store/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:t_store/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:t_store/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:t_store/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:t_store/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_state.dart';
import 'package:t_store/features/personalization/presentation/views/settings_view.dart';
import 'package:t_store/features/shop/presentation/cubit/banners_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/banners_state.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_state.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_state.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/products_state.dart';
import 'package:t_store/features/shop/presentation/views/home_view.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_state.dart';
import 'package:t_store/l10n/app_localizations.dart';

class MockSignInUsecase extends Mock implements SignInUsecase {}

class MockSignUpUsecase extends Mock implements SignUpUsecase {}

class MockSignOutUsecase extends Mock implements SignOutUsecase {}

class MockResetPasswordUsecase extends Mock implements ResetPasswordUsecase {}

class MockGetCurrentUserUsecase extends Mock implements GetCurrentUserUsecase {}

class MockProductsCubit extends Mock implements ProductsCubit {}

class MockCategoriesCubit extends Mock implements CategoriesCubit {}

class MockBrandsCubit extends Mock implements BrandsCubit {}

class MockBannersCubit extends Mock implements BannersCubit {}

class MockCartCubit extends Mock implements CartCubit {}

class MockWishlistCubit extends Mock implements WishlistCubit {}

void main() {
  late AuthCubit authCubit;
  late MockProductsCubit mockProductsCubit;
  late MockCategoriesCubit mockCategoriesCubit;
  late MockBrandsCubit mockBrandsCubit;
  late MockBannersCubit mockBannersCubit;
  late MockCartCubit mockCartCubit;
  late MockWishlistCubit mockWishlistCubit;

  setUpAll(() async {
    await initializeDateFormatting('ar');
    registerFallbackValue(const NoParams());
  });

  setUp(() async {
    await sl.reset();
    sl.registerFactory<NavigationMenuCubit>(() => NavigationMenuCubit());

    authCubit = AuthCubit(
      signInUsecase: MockSignInUsecase(),
      signUpUsecase: MockSignUpUsecase(),
      signOutUsecase: MockSignOutUsecase(),
      resetPasswordUsecase: MockResetPasswordUsecase(),
      getCurrentUserUsecase: MockGetCurrentUserUsecase(),
    );

    mockProductsCubit = MockProductsCubit();
    mockCategoriesCubit = MockCategoriesCubit();
    mockBrandsCubit = MockBrandsCubit();
    mockBannersCubit = MockBannersCubit();
    mockCartCubit = MockCartCubit();
    mockWishlistCubit = MockWishlistCubit();

    when(
      () => mockProductsCubit.state,
    ).thenReturn(const ProductsLoaded(products: []));
    when(
      () => mockProductsCubit.stream,
    ).thenAnswer((_) => const Stream<ProductsState>.empty());
    when(
      () => mockProductsCubit.getProducts(
        isFeatured: any(named: 'isFeatured'),
        sortBy: any(named: 'sortBy'),
        ascending: any(named: 'ascending'),
        refresh: any(named: 'refresh'),
      ),
    ).thenAnswer((_) async {});
    when(() => mockProductsCubit.close()).thenAnswer((_) async {});

    when(
      () => mockCategoriesCubit.state,
    ).thenReturn(const CategoriesLoaded([]));
    when(
      () => mockCategoriesCubit.stream,
    ).thenAnswer((_) => const Stream<CategoriesState>.empty());
    when(() => mockCategoriesCubit.getCategories()).thenAnswer((_) async {});
    when(() => mockCategoriesCubit.close()).thenAnswer((_) async {});

    when(() => mockBrandsCubit.state).thenReturn(const BrandsLoaded([]));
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

    when(() => mockCartCubit.state).thenReturn(const CartLoaded([]));
    when(
      () => mockCartCubit.stream,
    ).thenAnswer((_) => const Stream<CartState>.empty());
    when(() => mockCartCubit.itemCount).thenReturn(0);
    when(() => mockCartCubit.totalPrice).thenReturn(0.0);
    when(() => mockCartCubit.getCartItems()).thenAnswer((_) async {});
    when(() => mockCartCubit.close()).thenAnswer((_) async {});

    when(() => mockWishlistCubit.state).thenReturn(WishlistLoaded(const []));
    when(
      () => mockWishlistCubit.stream,
    ).thenAnswer((_) => const Stream<WishlistState>.empty());
    when(() => mockWishlistCubit.isInWishlist(any())).thenReturn(false);
    when(() => mockWishlistCubit.getWishlist()).thenAnswer((_) async {});
    when(() => mockWishlistCubit.close()).thenAnswer((_) async {});
  });

  tearDown(() async {
    await authCubit.close();
    await sl.reset();
  });

  testWidgets(
    'tapping Continue as Guest enters guest mode in Arabic RTL and opens HomeView',
    (tester) async {
      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<AuthCubit>.value(value: authCubit),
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
          child: const MaterialApp(
            locale: Locale('ar'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: LoginView(),
          ),
        ),
      );

      expect(
        Directionality.of(tester.element(find.byType(LoginView))),
        TextDirection.rtl,
      );

      final guestButton = find.text('الدخول كضيف');
      expect(guestButton, findsOneWidget);

      await tester.ensureVisible(guestButton);
      await tester.tap(guestButton);
      await tester.pumpAndSettle();

      expect(authCubit.state, isA<AuthGuest>());
      expect(find.byType(HomeView), findsOneWidget);
      expect(find.text('زائر'), findsOneWidget);

      // Navigate to Profile/Settings tab and verify guest UI and Sign In button
      await tester.tap(find.text('حسابي'));
      await tester.pumpAndSettle();

      expect(find.byType(SettingsView), findsOneWidget);
      expect(find.text('زائر'), findsOneWidget);
      expect(find.text('سجّل الدخول لإدارة حسابك'), findsOneWidget);

      // Tap Sign In from Settings to exit guest mode back to LoginView
      final signInBtn = find.text('تسجيل الدخول / إنشاء حساب');
      await tester.ensureVisible(signInBtn);
      await tester.tap(signInBtn);
      await tester.pumpAndSettle();

      expect(authCubit.state, isA<AuthUnauthenticated>());
      expect(find.byType(LoginView), findsOneWidget);
    },
  );
}
