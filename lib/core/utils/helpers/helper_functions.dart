import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_durations.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/theme/app_typography.dart';
import 'package:t_store/core/widgets/app_button.dart';

class THelperFunctions {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static Color? getColor(String value) {
    final normalized = value.trim().toLowerCase();
    switch (normalized) {
      case 'green':
      case 'أخضر':
        return Colors.green;
      case 'red':
      case 'أحمر':
        return Colors.red;
      case 'blue':
      case 'أزرق':
        return Colors.blue;
      case 'pink':
      case 'وردي':
        return Colors.pink;
      case 'grey':
      case 'gray':
      case 'رمادي':
        return Colors.grey;
      case 'purple':
      case 'بنفسجي':
        return Colors.purple;
      case 'black':
      case 'أسود':
        return Colors.black;
      case 'white':
      case 'أبيض':
        return Colors.white;
      case 'yellow':
      case 'أصفر':
        return Colors.yellow;
      case 'orange':
      case 'برتقالي':
        return Colors.deepOrange;
      case 'brown':
      case 'بني':
        return Colors.brown;
      case 'teal':
      case 'تركواز':
        return Colors.teal;
      case 'indigo':
      case 'نيلي':
        return Colors.indigo;
      default:
        return null;
    }
  }

  static Future<bool> showLocationServiceDialog(BuildContext context) async {
    return await showGeneralDialog<bool>(
          context: context,
          barrierDismissible: false,
          barrierLabel: 'Location Services',
          transitionDuration: AppDurations.effective(
            context,
            AppDurations.normal,
          ),
          pageBuilder: (dialogContext, animation, secondaryAnimation) {
            final palette = dialogContext.palette;
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: AppDurations.decelerateCurve,
              ),
              child: AlertDialog(
                icon: Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: palette.warningSoft,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.location_off_rounded,
                    color: palette.warning,
                    size: 28,
                  ),
                ),
                title: const Text(
                  'خدمة الموقع معطلة',
                  textAlign: TextAlign.center,
                ),
                content: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: palette.warningSoft,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: palette.warning),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          'يرجى تفعيل خدمة الموقع في إعدادات جهازك للمتابعة',
                          style: Theme.of(dialogContext).textTheme.bodyMedium
                              ?.copyWith(color: palette.textPrimary),
                        ),
                      ),
                    ],
                  ),
                ),
                actionsPadding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  0,
                  AppSpacing.xl,
                  AppSpacing.xl,
                ),
                actions: [
                  Row(
                    children: [
                      Expanded(
                        child: AppButton.secondary(
                          label: 'إلغاء',
                          onPressed: () =>
                              Navigator.of(dialogContext).pop(false),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: AppButton.primary(
                          label: 'فتح الإعدادات',
                          icon: Icons.settings_outlined,
                          onPressed: () async {
                            await Geolocator.openLocationSettings();
                            if (dialogContext.mounted) {
                              Navigator.of(dialogContext).pop(true);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ) ??
        false;
  }

  static Future<bool> showPermissionDialog(BuildContext context) async {
    return await showGeneralDialog<bool>(
          context: context,
          barrierDismissible: false,
          barrierLabel: 'Location Permission',
          transitionDuration: AppDurations.effective(
            context,
            AppDurations.normal,
          ),
          pageBuilder: (dialogContext, animation, secondaryAnimation) {
            final palette = dialogContext.palette;
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: AppDurations.decelerateCurve,
              ),
              child: AlertDialog(
                icon: Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: palette.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.location_on_outlined,
                    color: palette.primary,
                    size: 28,
                  ),
                ),
                title: const Text(
                  'يحتاج التطبيق إلى إذن الموقع',
                  textAlign: TextAlign.center,
                ),
                content: Text(
                  'يحتاج التطبيق إلى الوصول إلى موقعك لتوفير خدمة أفضل وتحديد عنوان التسليم الخاص بك.',
                  textAlign: TextAlign.center,
                  style: Theme.of(dialogContext).textTheme.bodyMedium?.copyWith(
                    color: palette.textSecondary,
                  ),
                ),
                actionsPadding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  0,
                  AppSpacing.xl,
                  AppSpacing.xl,
                ),
                actions: [
                  Row(
                    children: [
                      Expanded(
                        child: AppButton.secondary(
                          label: 'لا',
                          onPressed: () =>
                              Navigator.of(dialogContext).pop(false),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: AppButton.primary(
                          label: 'نعم',
                          onPressed: () =>
                              Navigator.of(dialogContext).pop(true),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ) ??
        false;
  }

  static void showSnackBar({
    required BuildContext context,
    required String message,
    SnackBarType type = SnackBarType.info,
    Duration duration = const Duration(milliseconds: 2200),
  }) {
    final backgroundColor = switch (type) {
      SnackBarType.success => AppColors.success,
      SnackBarType.error => AppColors.error,
      SnackBarType.warning => AppColors.warning,
      SnackBarType.info => AppColors.primary,
    };

    final iconData = switch (type) {
      SnackBarType.success => Icons.check_circle_outline_rounded,
      SnackBarType.error => Icons.error_outline_rounded,
      SnackBarType.warning => Icons.warning_amber_rounded,
      SnackBarType.info => Icons.info_outline_rounded,
    };

    final textColor = type == SnackBarType.warning
        ? AppColors.black
        : AppColors.white;

    final snackBar = SnackBar(
      content: Row(
        children: [
          Icon(iconData, color: textColor, size: 20),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontFamilyFallback: AppTypography.fontFallback,
                color: AppColors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ).copyWith(color: textColor),
            ),
          ),
        ],
      ),
      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      duration: duration,
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
    );

    final messenger = ScaffoldMessenger.maybeOf(context);
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static void showAlert({
    required BuildContext context,
    required String title,
    required String message,
    String? primaryButtonText,
    String? secondaryButtonText,
    VoidCallback? primaryAction,
    VoidCallback? secondaryAction,
  }) {
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            if (secondaryButtonText != null)
              AppButton.text(
                label: secondaryButtonText,
                onPressed:
                    secondaryAction ?? () => Navigator.of(dialogContext).pop(),
              ),
            AppButton.primary(
              label: primaryButtonText ?? 'حسناً',
              fullWidth: false,
              onPressed:
                  primaryAction ?? () => Navigator.of(dialogContext).pop(),
            ),
          ],
        );
      },
    );
  }

  static void navigateToScreen(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => screen));
  }

  static void popScreen(BuildContext context) {
    Navigator.of(context).maybePop();
  }

  static void navigateReplacementToScreen(BuildContext context, Widget screen) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(builder: (_) => screen),
    );
  }

  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) {
      return text;
    }
    return '${text.substring(0, maxLength)}...';
  }

  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static Size screenSize(BuildContext context) {
    return MediaQuery.sizeOf(context);
  }

  static double screenHeight(BuildContext context) {
    return MediaQuery.sizeOf(context).height;
  }

  static double screenWidth(BuildContext context) {
    return MediaQuery.sizeOf(context).width;
  }

  static String getFormattedDate(
    DateTime date, {
    String format = 'dd MMM yyyy',
  }) {
    return DateFormat(format).format(date);
  }

  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }

  static List<Widget> wrapWidgets(List<Widget> widgets, int rowSize) {
    final wrappedList = <Widget>[];
    for (var i = 0; i < widgets.length; i += rowSize) {
      final rowChildren = widgets.sublist(
        i,
        i + rowSize > widgets.length ? widgets.length : i + rowSize,
      );
      wrappedList.add(Row(children: rowChildren));
    }
    return wrappedList;
  }

  static void hideKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }
}
