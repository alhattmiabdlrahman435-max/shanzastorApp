import 'dart:io' show Platform;
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Standards and design guidelines for iOS (Apple HIG) and Android (Material 3).
class AppPlatform {
  AppPlatform._();

  // ---------------------------------------------------------------------------
  // Platform Detection Helpers
  // ---------------------------------------------------------------------------

  /// Checks if the current target platform is iOS.
  static bool isIOS([BuildContext? context]) {
    if (context != null) {
      return Theme.of(context).platform == TargetPlatform.iOS;
    }
    return !kIsWeb && Platform.isIOS;
  }

  /// Checks if the current target platform is Android.
  static bool isAndroid([BuildContext? context]) {
    if (context != null) {
      return Theme.of(context).platform == TargetPlatform.android;
    }
    return !kIsWeb && Platform.isAndroid;
  }

  /// Checks if the app is running on Web.
  static bool get isWeb => kIsWeb;

  /// Returns the current active [TargetPlatform].
  static TargetPlatform platformOf(BuildContext context) {
    return Theme.of(context).platform;
  }

  /// Adaptive value selector based on operating system.
  static T adaptive<T>(
    BuildContext context, {
    required T ios,
    required T android,
    T? web,
    T? macos,
    T? windows,
  }) {
    final platform = Theme.of(context).platform;
    if (kIsWeb && web != null) return web;
    switch (platform) {
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos ?? ios;
      case TargetPlatform.windows:
        return windows ?? android;
      case TargetPlatform.android:
      default:
        return android;
    }
  }

  // ---------------------------------------------------------------------------
  // iOS UI Standards (Apple Human Interface Guidelines - HIG)
  // ---------------------------------------------------------------------------
  static const IosStandards ios = IosStandards._();

  // ---------------------------------------------------------------------------
  // Android UI Standards (Google Material 3 Guidelines)
  // ---------------------------------------------------------------------------
  static const AndroidStandards android = AndroidStandards._();

  // ---------------------------------------------------------------------------
  // Adaptive UI Standard Shortcuts
  // ---------------------------------------------------------------------------

  /// Recommended minimum touch target size (44pt on iOS, 48dp on Android).
  static double minTouchTarget(BuildContext context) {
    return adaptive<double>(
      context,
      ios: IosStandards.minTouchTarget,
      android: AndroidStandards.minTouchTarget,
    );
  }

  /// Recommended top app bar height.
  static double appBarHeight(BuildContext context) {
    return adaptive<double>(
      context,
      ios: IosStandards.navBarHeight,
      android: AndroidStandards.topAppBarHeight,
    );
  }

  /// Recommended bottom navigation bar height.
  static double bottomNavHeight(BuildContext context) {
    return adaptive<double>(
      context,
      ios: IosStandards.tabBarHeight,
      android: AndroidStandards.bottomNavHeight,
    );
  }

  /// Recommended card corner radius.
  static double cardRadius(BuildContext context) {
    return adaptive<double>(
      context,
      ios: IosStandards.cardRadius,
      android: AndroidStandards.cardRadius,
    );
  }

  /// Recommended bottom sheet top corner radius.
  static double bottomSheetRadius(BuildContext context) {
    return adaptive<double>(
      context,
      ios: IosStandards.bottomSheetRadius,
      android: AndroidStandards.bottomSheetRadius,
    );
  }

  /// Recommended button corner radius.
  static double buttonRadius(BuildContext context) {
    return adaptive<double>(
      context,
      ios: IosStandards.buttonRadius,
      android: AndroidStandards.buttonRadius,
    );
  }

  /// Recommended logo / brand icon corner radius.
  static double logoRadius(BuildContext context, [double size = 104]) {
    return adaptive<double>(
      context,
      ios: IosStandards.logoRadius(size),
      android: AndroidStandards.logoRadius,
    );
  }

  /// Recommended logo / brand icon [BorderRadius].
  static BorderRadius logoBorderRadius(BuildContext context, [double size = 104]) {
    return BorderRadius.circular(logoRadius(context, size));
  }

  /// Recommended scroll physics (Bouncing on iOS, Clamping/Scrollable on Android).
  static ScrollPhysics scrollPhysics(BuildContext context) {
    return adaptive<ScrollPhysics>(
      context,
      ios: const BouncingScrollPhysics(),
      android: const ClampingScrollPhysics(),
    );
  }

  /// Recommended transition animation duration.
  static Duration animationDuration(BuildContext context) {
    return adaptive<Duration>(
      context,
      ios: IosStandards.animationDuration,
      android: AndroidStandards.animationDuration,
    );
  }

  /// Recommended animation curve.
  static Curve animationCurve(BuildContext context) {
    return adaptive<Curve>(
      context,
      ios: IosStandards.animationCurve,
      android: AndroidStandards.animationCurve,
    );
  }

  /// Pick an adaptive icon based on platform.
  static IconData adaptiveIcon(
    BuildContext context, {
    required IconData iosIcon,
    required IconData androidIcon,
  }) {
    return adaptive<IconData>(
      context,
      ios: iosIcon,
      android: androidIcon,
    );
  }

  /// Displays a platform-adaptive dialog (CupertinoAlertDialog on iOS, Material 3 AlertDialog on Android).
  static Future<T?> showPlatformDialog<T>({
    required BuildContext context,
    required Widget title,
    required Widget content,
    required List<Widget> actions,
  }) {
    if (isIOS(context)) {
      return showCupertinoDialog<T>(
        context: context,
        builder: (ctx) => CupertinoAlertDialog(
          title: title,
          content: content,
          actions: actions,
        ),
      );
    }
    return showDialog<T>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: title,
        content: content,
        actions: actions,
      ),
    );
  }
}

/// iOS (Apple Human Interface Guidelines) UI Standards & Design Metrics.
class IosStandards {
  const IosStandards._();

  // Touch Targets & Heights (Apple Human Interface Guidelines)
  static const double minTouchTarget = 44.0; // 44x44 pt minimum touch area
  static const double buttonHeightMini = 28.0; // Apple HIG Mini button
  static const double buttonHeightSmall = 32.0; // Apple HIG Small button
  static const double buttonHeightRegular = 44.0; // Apple HIG Regular button
  static const double buttonHeightLarge = 52.0; // Apple HIG Large button (Prominent CTA)
  static const double buttonHeightExtraLarge = 64.0; // Apple HIG Extra Large button
  static const double navBarHeight = 44.0; // Standard Navigation Bar
  static const double navBarLargeTitleHeight = 96.0; // Large Title Nav Bar
  static const double tabBarHeight = 49.0; // Standard Tab Bar
  static const double iconSize = 22.0; // Standard iOS navigation icon size

  // Corner Radii (Apple HIG iOS 18 Card & Platter Standards)
  static const double cardRadiusSmall = 12.0; // Apple small tags & pills
  static const double cardRadiusMedium = 18.0; // Apple medium inner containers
  static const double cardRadiusLarge = 32.0; // Apple large hero cards, sheets & Apple Intelligence overlay
  static const double cardRadius = 28.0; // Standard Apple iOS 18 card & platter radius (28.0 pt)
  static const double buttonRadius = 100.0; // Apple HIG Full Pill / Capsule shape
  static const double bottomSheetRadius = 14.0; // iOS modal sheet radius
  static const double dialogRadius = 14.0; // Cupertino Alert Dialog radius
  static const double textFieldRadius = 10.0; // Cupertino Text Field radius
  static const double logoRadiusRatio = 0.2237; // Standard Apple HIG continuous corner curvature ratio (~22.4%)
  static double logoRadius(double size) => size * logoRadiusRatio;

  // Visual Effects & Blur
  static const double blurSigma = 20.0; // Standard Frosted Glass Blur
  static const double glassOpacity = 0.75; // Backdrop blur opacity

  // Animations & Transitions
  static const Duration animationDuration = Duration(milliseconds: 250);
  static const Curve animationCurve = Curves.fastOutSlowIn;

  // Cupertino Color System Helpers
  static const Color cupertinoBlue = CupertinoColors.activeBlue;
  static const Color cupertinoBackground = CupertinoColors.systemGroupedBackground;
  static const Color cupertinoSurface = CupertinoColors.secondarySystemGroupedBackground;
  static const Color cupertinoLabel = CupertinoColors.label;
}

/// Android (Google Material 3) UI Standards & Design Metrics.
class AndroidStandards {
  const AndroidStandards._();

  // Touch Targets & Heights
  static const double minTouchTarget = 48.0; // 48x48 dp minimum touch target
  static const double topAppBarHeight = 64.0; // Material 3 Top App Bar
  static const double bottomNavHeight = 80.0; // Material 3 Navigation Bar
  static const double iconSize = 24.0; // Standard Material icon size

  // Corner Radii (Material 3 Shape Scale)
  static const double radiusExtraSmall = 4.0;
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double cardRadius = 16.0; // M3 Medium Card
  static const double radiusLarge = 16.0;
  static const double radiusExtraLarge = 28.0;
  static const double bottomSheetRadius = 28.0; // M3 Modal Bottom Sheet
  static const double dialogRadius = 28.0; // M3 Dialog Radius
  static const double buttonRadius = 100.0; // Full Pill / Capsule shape
  static const double pillRadius = 100.0; // Full Pill Radius
  static const double logoRadius = radiusExtraLarge; // Material 3 Extra-Large Container (28.0 dp)

  // Material 3 Elevation Levels (dp)
  static const double elevationLevel0 = 0.0;
  static const double elevationLevel1 = 1.0;
  static const double elevationLevel2 = 3.0;
  static const double elevationLevel3 = 6.0;
  static const double elevationLevel4 = 8.0;
  static const double elevationLevel5 = 12.0;

  // Animations & Motion
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Curve animationCurve = Curves.easeInOutCubicEmphasized;
}
