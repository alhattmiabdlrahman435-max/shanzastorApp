import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/widgets/read_more.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_cached_image.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/core/widgets/app_status_badge.dart';
import 'package:t_store/features/reviews/domain/entities/review_entity.dart';
import 'package:t_store/features/shop/presentation/widgets/custom_rating_bar_indicator.dart';

/// User Review Card conforming to Apple HIG standards:
/// - 28.0 pt corner radius with multi-layered subtle ambient depth
/// - Circular profile avatar with fail-safe caching
/// - Gold rating stars, verified badge, and hairline divider
class UserReviewCard extends StatelessWidget {
  const UserReviewCard({super.key, this.review});

  final ReviewEntity? review;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final userName =
        (review?.userName != null && review!.userName!.trim().isNotEmpty)
            ? review!.userName!
            : l10n.guestUser;
    final avatarUrl = review?.userAvatar;
    final rating = (review?.rating ?? 5).toDouble();
    final formattedDate = TFormatter.formatShortDate(
      review?.createdAt,
      locale: context.localeCode,
    );
    final hasTitle = review?.title != null && review!.title!.trim().isNotEmpty;
    final hasComment =
        review?.comment != null && review!.comment!.trim().isNotEmpty;

    return AppCard(
      borderRadius: AppRadius.card,
      withShadow: true,
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Container(
                  width: 44,
                  height: 44,
                  color: palette.surfaceSecondary,
                  child: (avatarUrl != null && avatarUrl.startsWith('http'))
                      ? AppCachedImage(
                          imageUrl: avatarUrl,
                          fit: BoxFit.cover,
                          errorIcon: Iconsax.user,
                        )
                      : Image.asset(
                          TImages.userProfileImage2,
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (review?.isVerifiedPurchase ?? false)
                          AppStatusBadge(
                            label: l10n.verifiedPurchase,
                            tone: AppBadgeTone.primary,
                            icon: Iconsax.verify5,
                            compact: true,
                          ),
                        Text(
                          formattedDate,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: palette.textSecondary,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          CustomRatingBarIndicator(
            rating: rating,
          ),
          if (hasTitle || hasComment) ...[
            const SizedBox(height: AppSpacing.sm),
            Divider(color: palette.border.withValues(alpha: 0.6), height: 1),
            const SizedBox(height: AppSpacing.sm),
          ],
          if (hasTitle) ...[
            Text(
              review!.title!,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
          if (hasComment) ...[
            const SizedBox(height: AppSpacing.xs),
            ReadMore(text: review!.comment!),
          ],
          if (review?.hasAdminReply ?? false) ...[
            const SizedBox(height: AppSpacing.sm),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: palette.primarySoft.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(
                  color: palette.primary.withValues(alpha: 0.25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Iconsax.verify5,
                        size: 16,
                        color: palette.primary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        context.localeCode == 'ar'
                            ? 'رد المتجر الرسمي'
                            : 'Official Store Reply',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: palette.primary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    review!.adminReply!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
