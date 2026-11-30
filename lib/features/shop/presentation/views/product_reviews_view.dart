import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/core/widgets/app_text_field.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/reviews/presentation/cubit/reviews_cubit.dart';
import 'package:t_store/features/reviews/presentation/cubit/reviews_state.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/presentation/widgets/custom_rating_bar_indicator.dart';
import 'package:t_store/features/shop/presentation/widgets/product_overall_rating.dart';
import 'package:t_store/features/shop/presentation/widgets/user_review_card.dart';

class ProductReviewsView extends StatelessWidget {
  const ProductReviewsView({super.key, this.product});

  final ProductEntity? product;

  @override
  Widget build(BuildContext context) {
    final productId = product?.id;
    if (productId == null) {
      return _ProductReviewsBody(product: product);
    }

    return BlocProvider<ReviewsCubit>(
      create: (_) => sl<ReviewsCubit>()..getProductReviews(productId),
      child: _ProductReviewsBody(product: product),
    );
  }
}

class _ProductReviewsBody extends StatelessWidget {
  const _ProductReviewsBody({this.product});

  final ProductEntity? product;

  bool _isGuest(BuildContext context) {
    try {
      final authState = context.read<AuthCubit>().state;
      return authState is AuthGuest || authState is AuthUnauthenticated;
    } catch (_) {
      return false;
    }
  }

  Future<void> _showAddReviewDialog(BuildContext context) async {
    final productId = product?.id;
    if (productId == null) return;
    final reviewsCubit = context.read<ReviewsCubit>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _AddReviewDialog(
        onSubmit: ({required rating, title, comment}) {
          reviewsCubit.addReview(
            productId: productId,
            rating: rating,
            title: title,
            comment: comment,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;

    return AppScaffold(
      dismissKeyboardOnTap: false,
      appBar: CustomAppBar(
        appBarModel: AppBarModel(
          hasArrowBack: true,
          title: Text(
            l10n.reviewsAndRatings,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          actions: [
            if (product != null && !_isGuest(context))
              AppIconButton(
                icon: Iconsax.add_circle,
                tooltip: l10n.addReview,
                onPressed: () => _showAddReviewDialog(context),
              ),
          ],
        ),
      ),
      body: product == null
          ? EmptyStateWidget(
              icon: Iconsax.star,
              title: l10n.noReviewsYet,
              subtitle: l10n.reviewsVerifiedNote,
            )
          : BlocConsumer<ReviewsCubit, ReviewsState>(
              listener: (context, state) {
                if (state is ReviewAdded) {
                  THelperFunctions.showSnackBar(
                    context: context,
                    message: l10n.reviewSubmitted,
                    type: SnackBarType.success,
                  );
                } else if (state is ReviewsError) {
                  THelperFunctions.showSnackBar(
                    context: context,
                    message: state.message,
                    type: SnackBarType.error,
                  );
                }
              },
              builder: (context, state) {
                if (state is ReviewsLoading || state is ReviewAdding) {
                  return const AppLoadingState();
                }

                if (state is ReviewsError) {
                  return AppErrorState(
                    message: state.message,
                    onRetry: () => context
                        .read<ReviewsCubit>()
                        .getProductReviews(product!.id, refresh: true),
                  );
                }

                final loadedState = state is ReviewsLoaded ? state : null;
                final reviews = loadedState?.reviews ?? const [];
                final stats = loadedState?.stats;
                final averageRating = stats?.averageRating ?? product!.rating;
                final totalReviews =
                    stats?.totalReviews ?? product!.reviewsCount;

                return SingleChildScrollView(
                  padding: AppSpacing.pagePadding(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.reviewsVerifiedNote,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: palette.textSecondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProductOverallRating(
                              stats: stats,
                              fallbackRating: product!.rating,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            CustomRatingBarIndicator(rating: averageRating),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              l10n.ratingsCount(
                                TFormatter.formatNumber(
                                  totalReviews,
                                  locale: context.localeCode,
                                ),
                              ),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sectionGap),
                      if (reviews.isEmpty)
                        EmptyStateWidget(
                          icon: Iconsax.star,
                          title: l10n.noReviewsYet,
                          actionLabel: !_isGuest(context)
                              ? l10n.addReview
                              : null,
                          onAction: !_isGuest(context)
                              ? () => _showAddReviewDialog(context)
                              : null,
                        )
                      else
                        ...reviews.map(
                          (review) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.md,
                            ),
                            child: UserReviewCard(review: review),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _AddReviewDialog extends StatefulWidget {
  const _AddReviewDialog({
    required this.onSubmit,
  });

  final void Function({
    required int rating,
    String? title,
    String? comment,
  }) onSubmit;

  @override
  State<_AddReviewDialog> createState() => _AddReviewDialogState();
}

class _AddReviewDialogState extends State<_AddReviewDialog> {
  final _titleController = TextEditingController();
  final _commentController = TextEditingController();
  int _selectedRating = 5;

  @override
  void dispose() {
    _titleController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;

    return AlertDialog(
      title: Text(l10n.addReview),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final star = index + 1;
                return IconButton(
                  tooltip: '$star',
                  onPressed: () {
                    setState(() => _selectedRating = star);
                  },
                  icon: Icon(
                    Iconsax.star5,
                    color: star <= _selectedRating
                        ? palette.warning
                        : palette.borderStrong,
                  ),
                );
              }),
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _titleController,
              textInputAction: TextInputAction.next,
              hintText: l10n.reviewTitleHint,
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _commentController,
              maxLines: 3,
              textInputAction: TextInputAction.newline,
              hintText: l10n.reviewCommentHint,
            ),
          ],
        ),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: AppButton.secondary(
                label: l10n.cancel,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: AppButton.primary(
                label: l10n.submit,
                onPressed: () {
                  final title = _titleController.text.trim();
                  final comment = _commentController.text.trim();
                  Navigator.of(context).pop();
                  widget.onSubmit(
                    rating: _selectedRating,
                    title: title.isEmpty ? null : title,
                    comment: comment.isEmpty ? null : comment,
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
