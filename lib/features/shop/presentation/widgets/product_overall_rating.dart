import 'package:flutter/material.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/reviews/domain/entities/review_entity.dart';
import 'package:t_store/features/shop/presentation/view_models/rating_progress_indicator_model.dart';
import 'package:t_store/features/shop/presentation/widgets/rating_progress_indicator.dart';

class ProductOverallRating extends StatelessWidget {
  const ProductOverallRating({
    super.key,
    this.stats,
    this.fallbackRating = 0.0,
  });

  final ProductReviewStats? stats;
  final double fallbackRating;

  double _ratio(int count, int total) {
    if (total <= 0) return 0.0;
    return (count / total).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.localeCode;
    final avg = stats?.averageRating ?? fallbackRating;
    final total = stats?.totalReviews ?? 0;

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              TFormatter.formatNumber(
                double.parse(avg.toStringAsFixed(1)),
                locale: locale,
              ),
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ),
        ),
        Expanded(
          flex: 7,
          child: Column(
            children: [
              RatingProgressIndicator(
                progressIndicatorModel: RatingProgressIndicatorModel(
                  text: TFormatter.formatNumber(5, locale: locale),
                  value: _ratio(stats?.fiveStarCount ?? 0, total),
                ),
              ),
              RatingProgressIndicator(
                progressIndicatorModel: RatingProgressIndicatorModel(
                  text: TFormatter.formatNumber(4, locale: locale),
                  value: _ratio(stats?.fourStarCount ?? 0, total),
                ),
              ),
              RatingProgressIndicator(
                progressIndicatorModel: RatingProgressIndicatorModel(
                  text: TFormatter.formatNumber(3, locale: locale),
                  value: _ratio(stats?.threeStarCount ?? 0, total),
                ),
              ),
              RatingProgressIndicator(
                progressIndicatorModel: RatingProgressIndicatorModel(
                  text: TFormatter.formatNumber(2, locale: locale),
                  value: _ratio(stats?.twoStarCount ?? 0, total),
                ),
              ),
              RatingProgressIndicator(
                progressIndicatorModel: RatingProgressIndicatorModel(
                  text: TFormatter.formatNumber(1, locale: locale),
                  value: _ratio(stats?.oneStarCount ?? 0, total),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
