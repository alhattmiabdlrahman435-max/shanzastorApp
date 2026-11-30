import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/circular_container_view_model.dart';
import 'package:t_store/core/common/widgets/circular_container.dart';
import 'package:t_store/core/common/widgets/curved_widget.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/yemeni_patterns.dart';

/// Top-level curved header container incorporating authentic Yemeni
/// architectural gradient and subtle Sana'ani Qamariya vector tracery.
class PrimaryHeaderContainer extends StatelessWidget {
  const PrimaryHeaderContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    final headerGradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: palette.isDark
          ? [
              const Color(0xFF2A1F17),
              const Color(0xFF1E1610),
            ]
          : [
              palette.primary,
              Color.lerp(palette.primary, const Color(0xFF3E2713), 0.4)!,
            ],
    );

    return CurvedWidget(
      child: Container(
        decoration: BoxDecoration(gradient: headerGradient),
        padding: EdgeInsets.zero,
        child: Stack(
          children: [
            // Sana'ani Qamariya tracery watermark
            PositionedDirectional(
              top: -60,
              end: -60,
              width: 300,
              height: 300,
              child: CustomPaint(
                painter: YemeniQamariyaPainter(
                  color: AppColors.accent,
                  opacity: palette.isDark ? 0.09 : 0.12,
                  strokeWidth: 1.0,
                ),
              ),
            ),
            PositionedDirectional(
              top: -150,
              end: -250,
              child: CircularContainer(
                circularContainerModel: CircularContainerModel(
                  height: 400,
                  width: 400,
                  borderRadius: 400,
                  color: AppColors.white.withValues(alpha: 0.04),
                ),
              ),
            ),
            PositionedDirectional(
              end: -300,
              top: 100,
              child: CircularContainer(
                circularContainerModel: CircularContainerModel(
                  height: 400,
                  width: 400,
                  borderRadius: 400,
                  color: AppColors.white.withValues(alpha: 0.04),
                ),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
