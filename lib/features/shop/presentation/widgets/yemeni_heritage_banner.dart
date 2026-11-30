import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/theme/yemeni_patterns.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/shop/presentation/views/all_products_view.dart';

/// Cultural heritage promotional banner celebrating authentic Yemeni goods
/// (Yemeni Mocha coffee, Sidr honey, Yemeni silver & artisanal products).
class YemeniHeritageBanner extends StatelessWidget {
  const YemeniHeritageBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final horizontal = AppSpacing.horizontalFor(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontal),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: palette.isDark
                ? [
                    const Color(0xFF2C2219),
                    const Color(0xFF1F1711),
                  ]
                : [
                    palette.primary,
                    const Color(0xFF422814),
                  ],
          ),
          boxShadow: [
            BoxShadow(
              color: palette.primary.withValues(alpha: 0.16),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: palette.accent.withValues(alpha: 0.35),
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Stack(
            children: [
              // Sana'ani Qamariya Tracery in background
              PositionedDirectional(
                end: -40,
                bottom: -40,
                width: 220,
                height: 220,
                child: CustomPaint(
                  painter: YemeniQamariyaPainter(
                    color: AppColors.accent,
                    opacity: 0.14,
                    strokeWidth: 1.2,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: palette.accent.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                            border: Border.all(
                              color: palette.accent.withValues(alpha: 0.6),
                              width: 0.8,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Iconsax.award,
                                size: 12,
                                color: palette.accent,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'أصالة وجودة مضمونة',
                                style: TextStyle(
                                  color: palette.accent,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'أصالة التراث اليمني بين يديك',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.2,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'أفضل منتجات البن اليمني الأصيل، العسل الدوعني، والحرف اليدوية الموثقة',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.white.withValues(alpha: 0.88),
                            height: 1.4,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: palette.accent,
                        foregroundColor: AppColors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 9,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        THelperFunctions.navigateToScreen(
                          context,
                          const AllProductsView(title: 'منتجات التراث اليمني'),
                        );
                      },
                      icon: Icon(
                        context.isRtl
                            ? Iconsax.arrow_left_2
                            : Iconsax.arrow_right_3,
                        size: 14,
                      ),
                      label: const Text(
                        'تسوق الآن',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
