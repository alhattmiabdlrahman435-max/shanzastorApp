import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';

class CustomRatingBarIndicator extends StatelessWidget {
  const CustomRatingBarIndicator({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return RatingBarIndicator(
      rating: rating,
      itemSize: 18,
      unratedColor: palette.borderStrong,
      itemBuilder: (_, _) => Icon(Iconsax.star5, color: palette.warning),
    );
  }
}
