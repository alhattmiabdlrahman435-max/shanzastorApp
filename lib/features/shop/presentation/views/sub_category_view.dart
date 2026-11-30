import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/view_models/rounded_image_view_model.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/common/widgets/horizontal_product_card.dart';
import 'package:t_store/core/common/widgets/product_shimmer.dart';
import 'package:t_store/core/common/widgets/rounded_image.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/shop/domain/entities/category_entity.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/products_state.dart';
import 'package:t_store/features/shop/presentation/views/all_products_view.dart';

class SubCategoryView extends StatelessWidget {
  const SubCategoryView({super.key, this.category});

  final CategoryEntity? category;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final title = category?.name ?? l10n.storeTitle;
    final bannerImage =
        (category?.imageUrl != null && category!.imageUrl!.isNotEmpty)
        ? category!.imageUrl!
        : TImages.promoBanner2;
    final textScale = MediaQuery.textScalerOf(
      context,
    ).scale(1.0).clamp(1.0, 2.0);
    final cardHeight = 136.0 + (textScale - 1.0) * 40.0;

    return BlocProvider<ProductsCubit>(
      create: (_) => sl<ProductsCubit>()
        ..getProducts(
          categoryId: category?.id,
          sortBy: 'rating',
          ascending: false,
          refresh: true,
        ),
      child: AppScaffold(
        dismissKeyboardOnTap: false,
        appBar: CustomAppBar(
          appBarModel: AppBarModel(hasArrowBack: true, title: Text(title)),
        ),
        body: SingleChildScrollView(
          padding: AppSpacing.pagePadding(context),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: palette.border),
                ),
                child: RoundedImage(
                  roundedImageModel: RoundedImageModel(
                    image: bannerImage,
                    isNetworkImage: bannerImage.startsWith('http'),
                    applyImageRadius: true,
                    borderRadius: AppRadius.lg,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sectionGap),
              SectionHeading(
                sectionHeadingModel: SectionHeadingModel(
                  title: title,
                  showActionButton: true,
                  actionButtonTitle: l10n.viewAll,
                  actionButtonOnPressed: () {
                    THelperFunctions.navigateToScreen(
                      context,
                      AllProductsView(title: title, categoryId: category?.id),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              BlocBuilder<ProductsCubit, ProductsState>(
                builder: (context, state) {
                  if (state is ProductsLoading || state is ProductsInitial) {
                    return const ProductShimmer();
                  }
                  if (state is ProductsError) {
                    return AppErrorState(
                      message: state.message,
                      onRetry: () {
                        context.read<ProductsCubit>().getProducts(
                          categoryId: category?.id,
                          sortBy: 'rating',
                          ascending: false,
                          refresh: true,
                        );
                      },
                    );
                  }
                  final products = state is ProductsLoaded
                      ? state.products
                      : const [];
                  if (products.isEmpty) {
                    return EmptyStateWidget(
                      icon: Iconsax.box_1,
                      title: l10n.noProductsFound,
                    );
                  }
                  return SizedBox(
                    height: cardHeight,
                    child: ListView.separated(
                      itemCount: products.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) =>
                          HorizontalProductCard(product: products[index]),
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: AppSpacing.md),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
