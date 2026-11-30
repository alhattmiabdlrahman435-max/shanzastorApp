import 'dart:async';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/network/network_connectivity_service.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_durations.dart';
import 'package:t_store/core/theme/app_spacing.dart';

class AppConnectivityBanner extends StatefulWidget {
  final Widget child;

  const AppConnectivityBanner({super.key, required this.child});

  @override
  State<AppConnectivityBanner> createState() => _AppConnectivityBannerState();
}

class _AppConnectivityBannerState extends State<AppConnectivityBanner> {
  late bool _isConnected;
  bool _showRestored = false;
  bool _isChecking = false;
  bool _dismissedManually = false;
  StreamSubscription<bool>? _subscription;
  Timer? _restoredTimer;

  @override
  void initState() {
    super.initState();
    _isConnected = NetworkConnectivityService.instance.isConnected;
    _subscription = NetworkConnectivityService.instance.onConnectivityChanged
        .listen((connected) {
      if (!mounted) return;
      if (!connected) {
        _restoredTimer?.cancel();
        setState(() {
          _isConnected = false;
          _showRestored = false;
          _dismissedManually = false;
          _isChecking = false;
        });
      } else {
        // Connected: Transition to green restored state, then auto-slide out
        _restoredTimer?.cancel();
        setState(() {
          _isConnected = true;
          _showRestored = true;
          _dismissedManually = false;
          _isChecking = false;
        });
        _restoredTimer = Timer(const Duration(milliseconds: 2000), () {
          if (mounted) {
            setState(() => _showRestored = false);
          }
        });
      }
    });
  }

  Future<void> _handleManualRetry() async {
    if (_isChecking) return;
    setState(() => _isChecking = true);
    final isOnline =
        await NetworkConnectivityService.instance.testRealConnection();
    if (mounted) {
      if (isOnline) {
        _restoredTimer?.cancel();
        setState(() {
          _isConnected = true;
          _showRestored = true;
          _dismissedManually = false;
          _isChecking = false;
        });
        _restoredTimer = Timer(const Duration(milliseconds: 2000), () {
          if (mounted) {
            setState(() => _showRestored = false);
          }
        });
      } else {
        setState(() => _isChecking = false);
      }
    }
  }

  @override
  void dispose() {
    _restoredTimer?.cancel();
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final showBanner = (!_isConnected && !_dismissedManually) || _showRestored;
    final isOnlineNow = _isConnected;

    return Stack(
      children: [
        widget.child,
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: AnimatedSwitcher(
            duration: AppDurations.normal,
            transitionBuilder: (child, animation) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, -1),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ),
                ),
                child: child,
              );
            },
            child: showBanner
                ? GestureDetector(
                    key: const ValueKey('connectivity_banner_container'),
                    onTap: !_isConnected ? _handleManualRetry : null,
                    onVerticalDragEnd: (details) {
                      if (details.primaryVelocity != null &&
                          details.primaryVelocity! < 0) {
                        setState(() => _dismissedManually = true);
                      }
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeInOut,
                      color: isOnlineNow ? AppColors.success : AppColors.error,
                      child: Material(
                        color: Colors.transparent,
                        elevation: 4,
                        child: SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: AppSpacing.xs,
                              horizontal: AppSpacing.md,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (_isChecking)
                                  const SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor:
                                          AlwaysStoppedAnimation<Color>(
                                        AppColors.white,
                                      ),
                                    ),
                                  )
                                else
                                  Icon(
                                    isOnlineNow
                                        ? Iconsax.tick_circle
                                        : Iconsax.wifi_square,
                                    color: AppColors.white,
                                    size: 16,
                                  ),
                                const SizedBox(width: AppSpacing.sm),
                                Flexible(
                                  child: Text(
                                    _isChecking
                                        ? 'جاري التحقق من الاتصال بالإنترنت...'
                                        : (isOnlineNow
                                            ? 'تم استعادة الاتصال بالإنترنت'
                                            : 'أنت تتصفح بدون اتصال - يتم عرض البيانات المحفوظة'),
                                    style: const TextStyle(
                                      color: AppColors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (!isOnlineNow && !_isChecking) ...[
                                  const SizedBox(width: AppSpacing.xs),
                                  const Icon(
                                    Iconsax.refresh,
                                    color: AppColors.white,
                                    size: 14,
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  InkWell(
                                    onTap: () {
                                      setState(() => _dismissedManually = true);
                                    },
                                    borderRadius: BorderRadius.circular(12),
                                    child: const Padding(
                                      padding: EdgeInsets.all(2.0),
                                      child: Icon(
                                        Icons.close,
                                        color: AppColors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }
}
