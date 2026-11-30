import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/search_container_view_model.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/primary_header_container.dart';
import 'package:t_store/core/common/widgets/search_container.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/theme/yemeni_patterns.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/shop/presentation/views/all_products_view.dart';
import 'package:t_store/features/shop/presentation/widgets/home_app_bar.dart';
import 'package:t_store/features/shop/presentation/widgets/home_categories.dart';

class HomeHeaderSection extends StatelessWidget {
  const HomeHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final horizontal = AppSpacing.horizontalFor(context);

    final sectionHeadingModel = SectionHeadingModel(
      showActionButton: false,
      title: l10n.popularCategories,
      textColor: AppColors.white,
    );
    final searchContainerModel = SearchContainerModel(
      icon: Iconsax.search_normal,
      title: l10n.searchInStore,
      showBackground: true,
      showBorder: false,
      padding: EdgeInsets.symmetric(horizontal: horizontal),
      onPressed: () {
        THelperFunctions.navigateToScreen(
          context,
          const AllProductsView(openSearch: true),
        );
      },
    );

    return PrimaryHeaderContainer(
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HomeAppBar(),
            const SizedBox(height: AppSpacing.sm),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontal),
              child: const Row(
                children: [
                  YemeniLocationPill(isLight: true),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            SearchContainer(searchContainerModel: searchContainerModel),
            const SizedBox(height: AppSpacing.sectionGap),
            Padding(
              padding: EdgeInsetsDirectional.only(start: horizontal),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeading(sectionHeadingModel: sectionHeadingModel),
                  const SizedBox(height: AppSpacing.md),
                  const HomeCategories(),
                  const SizedBox(height: AppSpacing.sectionGap),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
