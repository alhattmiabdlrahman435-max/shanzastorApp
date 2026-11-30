import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:t_store/core/common/widgets/navigation_menu.dart';
import 'package:t_store/core/cubits/navigation_menu_cubit/navigation_menu_cubit.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/supabase/supabase_service.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/theme/yemeni_patterns.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/views/on_boarding/on_boarding_view.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';

class AppEntryGate extends StatefulWidget {
  const AppEntryGate({super.key});

  static const String hasSeenOnboardingKey = 'HAS_SEEN_ONBOARDING_KEY';

  @override
  State<AppEntryGate> createState() => _AppEntryGateState();
}

class _AppEntryGateState extends State<AppEntryGate> {
  bool _isLoading = true;
  bool _hasSeenOnboarding = false;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    // 1. Ensure Supabase is initialized before child widgets query data
    await SupabaseService.ensureInitialized();

    // 2. Read preferences and auth state safely
    try {
      final prefs = sl.isRegistered<SharedPreferences>()
          ? sl<SharedPreferences>()
          : await SharedPreferences.getInstance();
      final seen = prefs.getBool(AppEntryGate.hasSeenOnboardingKey) ?? false;
      final isLoggedIn = SupabaseService.instance.isLoggedIn;
      _hasSeenOnboarding = seen || isLoggedIn;
    } catch (_) {
      _hasSeenOnboarding = false;
    }

    if (mounted) {
      setState(() => _isLoading = false);

      // Trigger background session & cart checks after navigation mounts
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<AuthCubit>().checkAuthStatus();
          context.read<CartCubit>().getCartItems();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      final palette = context.palette;
      return Scaffold(
        backgroundColor: palette.background,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const YemeniBrandLogo(size: 80, showText: true),
              const SizedBox(height: AppSpacing.xl),
              const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator.adaptive(strokeWidth: 2.5),
              ),
            ],
          ),
        ),
      );
    }

    if (_hasSeenOnboarding) {
      return BlocProvider<NavigationMenuCubit>(
        create: (_) => NavigationMenuCubit(),
        child: const NavigationMenu(),
      );
    }

    return const OnBoardingView();
  }
}
