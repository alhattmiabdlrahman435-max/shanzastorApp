import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:t_store/core/cubits/banner_carousel_slider_cubit_cubit/banner_carousel_slider_cubit.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/theme/app_theme.dart';
import 'package:t_store/core/theme/theme_cubit.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_connectivity_banner.dart';
import 'package:t_store/core/widgets/app_entry_gate.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/logic/on_boarding/on_boarding_cubit.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/banners_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:t_store/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:t_store/l10n/app_localizations.dart';

class TStore extends StatelessWidget {
  const TStore({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = sl.isRegistered<SharedPreferences>()
        ? sl<SharedPreferences>()
        : null;

    return MultiBlocProvider(
      providers: [
        // Theme
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit(prefs: prefs)),

        // Auth
        BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>()),

        // Shop
        BlocProvider<ProductsCubit>(create: (_) => sl<ProductsCubit>()),
        BlocProvider<CategoriesCubit>(create: (_) => sl<CategoriesCubit>()),
        BlocProvider<BrandsCubit>(create: (_) => sl<BrandsCubit>()),
        BlocProvider<BannersCubit>(create: (_) => sl<BannersCubit>()),

        // Cart & Wishlist
        BlocProvider<CartCubit>(create: (_) => sl<CartCubit>()),
        BlocProvider<WishlistCubit>(create: (_) => sl<WishlistCubit>()),

        // Notifications
        BlocProvider<NotificationsCubit>(create: (_) => sl<NotificationsCubit>()),

        // OnBoarding
        BlocProvider<OnBoardingCubit>(create: (_) => OnBoardingCubit()),

        // UI State
        BlocProvider<BannerCarouselSliderCubit>(
          create: (_) => BannerCarouselSliderCubit(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            navigatorKey: THelperFunctions.navigatorKey,
            onGenerateTitle: (context) => context.l10n.appName,
            locale: const Locale('ar'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            themeMode: themeMode,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            debugShowCheckedModeBanner: false,
            home: const AppEntryGate(),
            builder: (context, child) {
              return AppConnectivityBanner(
                child: child ?? const SizedBox.shrink(),
              );
            },
          );
        },
      ),
    );
  }
}
