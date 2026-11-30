import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_shadows.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

/// Special Discount / Promo Badge conforming to modern Apple & e-commerce design standards.
/// Features a vibrant gradient, discount icon, bold typography, and soft ambient glow.
class SaleTag extends StatelessWidget {
  const SaleTag({
    super.key,
    required this.discountPercentage,
    this.compact = false,
  });

  final double discountPercentage;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    const gradientColors = [Color(0xFFFF3366), Color(0xFFFF5E3A)];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3.5 : 5,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.cardSmall),
        boxShadow: AppShadows.badgeGlow(const Color(0xFFFF3366)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Iconsax.discount_shape,
            color: Colors.white,
            size: compact ? 11 : 13,
          ),
          const SizedBox(width: 4),
          Text(
            TFormatter.formatDiscount(
              discountPercentage,
              locale: context.localeCode,
            ),
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: compact ? 10 : 11.5,
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    );
  }
}
