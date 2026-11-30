import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:t_store/core/common/view_models/circular_icon_view_model.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_shadows.dart';
import 'package:t_store/core/theme/app_spacing.dart';

/// Performance-optimized, interactive circular icon button with spring scale feedback,
/// crisp tactile haptics, and Apple HIG touch target standards.
class CircularIcon extends StatefulWidget {
  const CircularIcon({
    super.key,
    required this.circularIconModel,
    this.tooltip,
    this.withShadow = true,
  });

  final CircularIconModel circularIconModel;
  final String? tooltip;
  final bool withShadow;

  @override
  State<CircularIcon> createState() => _CircularIconState();
}

class _CircularIconState extends State<CircularIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 140),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.28).animate(
      CurvedAnimation(
        parent: _animController,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.circularIconModel.onPressed == null) return;

    // Immediate tactile feedback (0ms latency)
    HapticFeedback.mediumImpact();

    // Trigger spring bounce animation
    _animController.forward().then((_) {
      if (mounted) {
        _animController.reverse();
      }
    });

    widget.circularIconModel.onPressed!();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final model = widget.circularIconModel;
    final visualWidth = model.width ?? 36.0;
    final visualHeight = model.height ?? 36.0;
    final hitWidth = visualWidth < AppSpacing.minTouchTarget
        ? AppSpacing.minTouchTarget
        : visualWidth;
    final hitHeight = visualHeight < AppSpacing.minTouchTarget
        ? AppSpacing.minTouchTarget
        : visualHeight;

    final resolvedBg =
        model.backgroundColor ?? palette.surface.withValues(alpha: 0.95);

    Widget button = Semantics(
      button: model.onPressed != null,
      label: widget.tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: _handleTap,
          child: SizedBox(
            width: hitWidth,
            height: hitHeight,
            child: Center(
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  width: visualWidth,
                  height: visualHeight,
                  decoration: BoxDecoration(
                    color: resolvedBg,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: palette.border.withValues(alpha: 0.5),
                      width: 0.8,
                    ),
                    boxShadow: widget.withShadow
                        ? AppShadows.floatingButtonShadow(context)
                        : null,
                  ),
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      transitionBuilder: (child, animation) {
                        return ScaleTransition(
                          scale: animation,
                          child: child,
                        );
                      },
                      child: Icon(
                        model.icon,
                        key: ValueKey(model.icon),
                        size: model.iconSize,
                        color: model.color ?? palette.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.tooltip != null && widget.tooltip!.isNotEmpty) {
      button = Tooltip(message: widget.tooltip!, child: button);
    }

    return button;
  }
}
