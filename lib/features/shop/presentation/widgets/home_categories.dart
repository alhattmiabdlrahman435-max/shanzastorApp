import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:t_store/core/common/view_models/horizontal_small_list_view_item_view_model.dart';
import 'package:t_store/core/common/widgets/horizontal_small_list_view.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_state.dart';
import 'package:t_store/features/shop/presentation/views/sub_category_view.dart';

class HomeCategories extends StatefulWidget {
  const HomeCategories({super.key});

  @override
  State<HomeCategories> createState() => _HomeCategoriesState();
}

class _HomeCategoriesState extends State<HomeCategories> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<CategoriesCubit>();
    if (cubit.state is CategoriesInitial) {
      cubit.getCategories();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(
      context,
    ).scale(1.0).clamp(1.0, 2.0);
    final listHeight = 96.0 + (textScale - 1.0) * 28.0;

    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, state) {
        if (state is CategoriesLoading || state is CategoriesInitial) {
          return SizedBox(
            height: listHeight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.lg),
              itemBuilder: (_, _) => Shimmer.fromColors(
                baseColor: Colors.white24,
                highlightColor: Colors.white54,
                child: Column(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Container(width: 48, height: 10, color: AppColors.white),
                  ],
                ),
              ),
            ),
          );
        }

        if (state is CategoriesLoaded && state.categories.isNotEmpty) {
          final categories = state.categories;
          final items = List.generate(categories.length, (index) {
            final category = categories[index];
            final fallbackIcon =
                TImages.categoryIcons[index % TImages.categoryIcons.length];
            final image =
                (category.imageUrl != null && category.imageUrl!.isNotEmpty)
                ? category.imageUrl!
                : fallbackIcon;

            return HorizontalSmallListViewItemModel(
              title: category.localizedName(context.localeCode),
              image: image,
              isNetworkImage: image.startsWith('http'),
              onTap: () {
                THelperFunctions.navigateToScreen(
                  context,
                  SubCategoryView(category: category),
                );
              },
            );
          });

          return SizedBox(
            height: listHeight,
            child: HorizontalSmallListView(items: items),
          );
        }

        return SizedBox(
          height: AppSpacing.minTouchTarget,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              context.l10n.noCategoriesFound,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors.white.withValues(alpha: 0.9),
              ),
            ),
          ),
        );
      },
    );
  }
}
