import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:t_store/core/network/network_connectivity_service.dart';
import 'package:t_store/core/services/deep_link_service.dart';
import 'package:t_store/core/supabase/supabase_service.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/utils/service_locator/service_locator.dart'
    as old_locator;
import 'package:t_store/t_store.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Global safety net: prevent unhandled async exceptions from crashing the app
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    debugPrint('FLUTTER_ERROR: ${details.exceptionAsString()}');
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('UNCAUGHT_ASYNC_ERROR: $error');
    return true; // Prevents app process termination on unexpected background error
  };

  Intl.defaultLocale = 'ar';

  // 1. Parallelize independent startup tasks for maximum responsiveness
  final initResults = await Future.wait([
    dotenv.load(fileName: '.env').catchError((_) {}),
    SharedPreferences.getInstance().catchError((_) => null as dynamic),
    initializeDateFormatting('ar'),
    initializeDateFormatting('en'),
  ]);

  final prefs = initResults[1] as SharedPreferences?;

  // 2. Setup service locators using pre-loaded prefs
  await setupServiceLocator(prefs: prefs);
  old_locator.setupOldServiceLocator();

  // 3. Kick off Supabase in parallel so it doesn't block the UI thread
  SupabaseService.initialize();

  // 4. Launch App UI immediately so iOS Main Thread delivers frame 1 instantly
  runApp(const TStore());

  // 5. Post-frame initialization: bind deep links & connectivity
  WidgetsBinding.instance.addPostFrameCallback((_) {
    NetworkConnectivityService.instance.initialize();
    DeepLinkService.instance.initialize();
  });
}
