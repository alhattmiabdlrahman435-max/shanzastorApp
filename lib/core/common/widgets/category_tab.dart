import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/brand_card_view_model.dart';
import 'package:t_store/core/common/view_models/brand_showcase_view_model.dart';
import 'package:t_store/core/common/view_models/category_tab_view_model.dart';
import 'package:t_store/core/common/view_models/grid_layout_view_model.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/brand_showcase.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/common/widgets/product_shimmer.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/common/widgets/vertical_product_card.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/widgets/grid_layout.dart';
import 'package:t_store/features/shop/domain/entities/category_entity.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/products_state.dart';
import 'package:t_store/features/shop/presentation/views/all_products_view.dart';

/// A performance-optimized category tab preserving its scroll state and products
/// via [AutomaticKeepAliveClientMixin] to prevent redundant queries and UI stutters.
class CategoryTab extends StatefulWidget {
  const CategoryTab({super.key, required this.categoryTabModel, this.category});

  final CategoryTabModel categoryTabModel;
  final CategoryEntity? category;

  @override
  State<CategoryTab> createState() => _CategoryTabState();
}

class _CategoryTabState extends State<CategoryTab>
    with AutomaticKeepAliveClientMixin {
  late final ProductsCubit _productsCubit;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _productsCubit = sl<ProductsCubit>();
    if (widget.category != null) {
      _productsCubit.getProducts(
        categoryId: widget.category!.id,
        sortBy: 'rating',
        ascending: false,
      );
    }
  }

  @override
  void dispose() {
    _productsCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = context.l10n;

    if (widget.category == null) {
      return EmptyStateWidget(icon: Iconsax.box_1, title: l10n.noProductsFound);
    }

    final basePadding = AppSpacing.pagePadding(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return BlocProvider.value(
      value: _productsCubit,
      child: SingleChildScrollView(
        padding: basePadding.copyWith(bottom: basePadding.bottom + bottomInset),
        child: BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            if (state is ProductsLoading || state is ProductsInitial) {
              return const ProductShimmer();
            }

            if (state is ProductsError) {
              return AppErrorState(
                message: state.message,
                onRetry: () {
                  _productsCubit.getProducts(
                    categoryId: widget.category!.id,
                    sortBy: 'rating',
                    ascending: false,
                    refresh: true,
                  );
                },
              );
            }

            final List<ProductEntity> products = state is ProductsLoaded
                ? state.products
                : const [];
            final List<String> previewImages = products
                .take(8)
                .map(
                  (p) => p.images.isNotEmpty
                      ? p.images.first
                      : (p.thumbnail ?? ''),
                )
                .where((url) => url.isNotEmpty)
                .toSet()
                .take(3)
                .toList();

            return Column(
              children: [
                if (previewImages.isNotEmpty) ...[
                  BrandShowcase(
                    BrandShowcaseModel(
                      brandCardModel: BrandCardModel(
                        isVerified: true,
                        showBorder: false,
                        image: widget.categoryTabModel
                            .brandShowcaseModel
                            .brandCardModel
                            .image,
                        brandName: widget.categoryTabModel
                            .brandShowcaseModel
                            .brandCardModel
                            .brandName,
                        productCount: products.length,
                        onTap: widget.categoryTabModel
                            .brandShowcaseModel
                            .brandCardModel
                            .onTap,
                      ),
                      topThreeProductsOfBrand: previewImages,
                    ),
                  ),
                ],
                SectionHeading(
                  sectionHeadingModel: SectionHeadingModel(
                    title: l10n.youMightLike,
                    showActionButton: products.isNotEmpty,
                    actionButtonTitle: l10n.viewAll,
                    actionButtonOnPressed: () {
                      THelperFunctions.navigateToScreen(
                        context,
                        AllProductsView(
                          title: widget.category!.name,
                          categoryId: widget.category!.id,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                if (products.isEmpty)
                  EmptyStateWidget(
                    icon: Iconsax.box_1,
                    title: l10n.noProductsFound,
                  )
                else
                  GridLayout(
                    gridLayoutModel: GridLayoutModel(
                      itemCount: products.length,
                      mainAxisExtent: 292,
                      itemBuilder: (context, index) =>
                          VerticalProductCard(product: products[index]),
                    ),
                  ),
                const SizedBox(height: AppSpacing.sectionGap),
              ],
            );
          },
        ),
      ),
    );
  }
}
