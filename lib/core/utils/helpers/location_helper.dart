import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_durations.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/logger_helper.dart';
import 'package:t_store/core/widgets/app_button.dart';

class LocationResult {
  final String? address;
  final double? latitude;
  final double? longitude;

  const LocationResult({
    this.address,
    this.latitude,
    this.longitude,
  });
}

class LocationHelper {
  static LocationSettings getPlatformSpecificSettings() {
    if (Platform.isAndroid) {
      LoggerHelper.info("Using Android-specific location settings");
      return AndroidSettings(accuracy: LocationAccuracy.best);
    } else if (Platform.isIOS) {
      LoggerHelper.info("Using iOS-specific location settings");
      return AppleSettings(accuracy: LocationAccuracy.best);
    } else {
      LoggerHelper.info("Using default location settings");
      return const LocationSettings(accuracy: LocationAccuracy.best);
    }
  }

  static Future<String?> getAddressFromCurrentLocation(
    BuildContext context,
  ) async {
    final res = await getCurrentLocationWithCoords(context);
    return res?.address;
  }

  static Future<LocationResult?> getCurrentLocationWithCoords(
    BuildContext context,
  ) async {
    try {
      LoggerHelper.info("بدء التحقق من أذونات الموقع...");

      var status = await Permission.location.status;
      if (!status.isGranted) {
        LoggerHelper.warning("لم يتم منح إذن الموقع. جارٍ طلب الإذن...");

        bool shouldRequestPermission =
            await THelperFunctions.showPermissionDialog(context);

        if (shouldRequestPermission) {
          status = await Permission.location.request();
          if (!status.isGranted) {
            LoggerHelper.error("تم رفض إذن الموقع.");

            if (status.isPermanentlyDenied) {
              bool shouldOpenSettings =
                  await showGeneralDialog<bool>(
                    context: context,
                    barrierDismissible: false,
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
                              color: palette.errorSoft,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.location_disabled_rounded,
                              color: palette.error,
                              size: 28,
                            ),
                          ),
                          title: const Text(
                            'إذن الموقع مطلوب',
                            textAlign: TextAlign.center,
                          ),
                          content: Text(
                            'لقد قمت برفض إذن الموقع بشكل دائم. يرجى تفعيله من إعدادات التطبيق للمتابعة.',
                            textAlign: TextAlign.center,
                            style: Theme.of(dialogContext).textTheme.bodyMedium
                                ?.copyWith(color: palette.textSecondary),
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
                                    onPressed: () {
                                      openAppSettings();
                                      Navigator.of(dialogContext).pop(true);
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

              if (shouldOpenSettings) {
                return null;
              }
            }
            return null;
          }
        } else {
          return null;
        }
      }

      LoggerHelper.info("التحقق من تفعيل خدمات الموقع...");

      if (!await Geolocator.isLocationServiceEnabled()) {
        LoggerHelper.error("خدمات الموقع معطلة.");
        bool shouldOpenSettings =
            await THelperFunctions.showLocationServiceDialog(context);
        if (!shouldOpenSettings ||
            !await Geolocator.isLocationServiceEnabled()) {
          return null;
        }
      }

      LoggerHelper.info("جارٍ تحديد الموقع الحالي...");

      // Show loading indicator
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext dialogContext) {
          final palette = dialogContext.palette;
          return PopScope(
            canPop: false,
            child: AlertDialog(
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: palette.primarySoft,
                      shape: BoxShape.circle,
                    ),
                    child: SizedBox(
                      width: 44,
                      height: 44,
                      child: CircularProgressIndicator.adaptive(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          palette.primary,
                        ),
                        strokeWidth: 3,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  Text(
                    'جارٍ تحديد موقعك...',
                    style: Theme.of(dialogContext).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
          );
        },
      );

      try {
        // Get platform-specific location settings
        final locationSettings = getPlatformSpecificSettings();

        // Get current position with platform-specific settings
        Position position = await Geolocator.getCurrentPosition(
          locationSettings: locationSettings,
        );

        // Close loading dialog
        Navigator.of(context).pop();

        LoggerHelper.debug(
          "تم تحديد الموقع: خط العرض ${position.latitude}, خط الطول ${position.longitude}",
        );

        LoggerHelper.info("جارٍ تحويل الإحداثيات إلى عنوان...");

        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks.first;
          // Create a more detailed address string
          List<String?> addressComponents =
              [place.locality, place.administrativeArea]
                  .where(
                    (component) => component != null && component.isNotEmpty,
                  )
                  .toList();

          String address = addressComponents
              .join(', ')
              .replaceAll(RegExp(r',\s*,'), ',')
              .replaceAll(RegExp(r'^\s*,\s*|\s*,\s*$'), '');

          // Show success snackbar
          THelperFunctions.showSnackBar(
            type: SnackBarType.success,
            context: context,
            message: 'تم تحديد موقعك بنجاح',
          );
          LoggerHelper.info("تم العثور على العنوان: $address");
          return LocationResult(
            address: address,
            latitude: position.latitude,
            longitude: position.longitude,
          );
        }

        return LocationResult(
          latitude: position.latitude,
          longitude: position.longitude,
        );
      } catch (e) {
        // Close loading dialog if it's still showing
        if (context.mounted && Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }

        // Show error snackbar
        if (context.mounted) {
          THelperFunctions.showSnackBar(
            type: SnackBarType.error,
            context: context,
            message: 'حدث خطأ في تحديد الموقع. يرجى المحاولة مرة أخرى.',
          );
        }

        LoggerHelper.error("حدث خطأ غير متوقع", e);
        return null;
      }
    } on PlatformException catch (e) {
      LoggerHelper.error("حدث خطأ في النظام", e.message);
      THelperFunctions.showSnackBar(
        type: SnackBarType.error,
        context: context,
        message:
            e.message ?? 'حدث خطأ أثناء تحديد الموقع. يرجى المحاولة مرة أخرى.',
      );
      return null;
    }
  }
}
