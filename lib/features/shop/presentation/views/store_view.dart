import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/view_models/brand_card_view_model.dart';
import 'package:t_store/core/common/view_models/brand_showcase_view_model.dart';
import 'package:t_store/core/common/view_models/cart_counter_icon_view_model.dart';
import 'package:t_store/core/common/view_models/category_tab_view_model.dart';
import 'package:t_store/core/common/view_models/grid_layout_view_model.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/view_models/tab_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/brand_card.dart';
import 'package:t_store/core/common/widgets/cart_counter_icon.dart';
import 'package:t_store/core/common/widgets/category_tab.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/common/widgets/product_shimmer.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/common/widgets/tab_bar.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/widgets/grid_layout.dart';
import 'package:t_store/features/shop/domain/entities/brand_entity.dart';
import 'package:t_store/features/shop/domain/entities/category_entity.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_state.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_state.dart';
import 'package:t_store/core/common/view_models/search_container_view_model.dart';
import 'package:t_store/core/common/widgets/search_container.dart';
import 'package:t_store/features/shop/presentation/views/all_products_view.dart';
import 'package:t_store/features/shop/presentation/views/all_brands_view.dart';
import 'package:t_store/features/shop/presentation/views/brand_products_view.dart';
import 'package:t_store/features/shop/presentation/views/cart_view.dart';

class StoreView extends StatefulWidget {
  const StoreView({super.key});

  @override
  State<StoreView> createState() => _StoreViewState();
}

class _StoreViewState extends State<StoreView> {
  @override
  void initState() {
    super.initState();
    final categoriesCubit = context.read<CategoriesCubit>();
    if (categoriesCubit.state is CategoriesInitial) {
      categoriesCubit.getCategories();
    }
    final brandsCubit = context.read<BrandsCubit>();
    if (brandsCubit.state is BrandsInitial) {
      brandsCubit.getBrands();
    }
  }

  String _localizeCategoryName(
    BuildContext context,
    dynamic categoryOrName,
  ) {
    final locale = context.localeCode;
    if (categoryOrName is CategoryEntity) {
      final localized = categoryOrName.localizedName(locale);
      if (localized != categoryOrName.name || locale != 'ar') return localized;
      return _fallbackCategoryAr(categoryOrName.name);
    }
    final rawName = categoryOrName.toString();
    if (locale != 'ar') return rawName;
    return _fallbackCategoryAr(rawName);
  }

  String _fallbackCategoryAr(String rawName) {
    final lower = rawName.trim().toLowerCase();
    switch (lower) {
      case 'electronics':
        return 'إلكترونيات';
      case 'clothes':
      case 'clothing':
        return 'ملابس';
      case 'shoes':
        return 'أحذية';
      case 'furniture':
        return 'أثاث';
      case 'accessories':
        return 'إكسسوارات';
      case 'sports':
        return 'رياضة';
      case 'cosmetics':
        return 'مستحضرات تجميل';
      case 'jewelry':
        return 'مجوهرات';
      case 'toys':
        return 'ألعاب';
      default:
        return rawName;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, categoriesState) {
        if (categoriesState is CategoriesLoading ||
            categoriesState is CategoriesInitial) {
          return AppScaffold(
            dismissKeyboardOnTap: false,
            appBar: CustomAppBar(
              appBarModel: AppBarModel(
                title: Text(
                  l10n.storeTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
            body: Padding(
              padding: AppSpacing.pagePadding(context),
              child: const ProductShimmer(),
            ),
          );
        }

        if (categoriesState is CategoriesError) {
          return AppScaffold(
            dismissKeyboardOnTap: false,
            appBar: CustomAppBar(
              appBarModel: AppBarModel(
                title: Text(
                  l10n.storeTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
            body: AppErrorState(
              title: l10n.storeTitle,
              message: categoriesState.message,
              onRetry: () {
                context.read<CategoriesCubit>().getCategories();
                context.read<BrandsCubit>().getBrands();
              },
            ),
          );
        }

        final categories = categoriesState is CategoriesLoaded
            ? categoriesState.categories
            : const [];

        if (categories.isEmpty) {
          return AppScaffold(
            dismissKeyboardOnTap: false,
            appBar: CustomAppBar(
              appBarModel: AppBarModel(
                title: Text(
                  l10n.storeTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
            body: EmptyStateWidget(
              icon: Iconsax.shop,
              title: l10n.storeTitle,
              subtitle: l10n.noCategoriesFound,
              actionLabel: l10n.retry,
              onAction: () => context.read<CategoriesCubit>().getCategories(),
            ),
          );
        }

        return DefaultTabController(
          length: categories.length,
          initialIndex: 0,
          child: AppScaffold(
            safeAreaBottom: false,
            dismissKeyboardOnTap: false,
            appBar: CustomAppBar(
              appBarModel: AppBarModel(
                title: Text(
                  l10n.storeTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                actions: [
                  CartCounterIcon(
                    cartCounterIconModel: CartCounterIconModel(
                      onPressed: () {
                        THelperFunctions.navigateToScreen(
                          context,
                          const CartView(),
                        );
                      },
                      color: palette.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            body: BlocBuilder<BrandsCubit, BrandsState>(
              builder: (context, brandsState) {
                final brands = brandsState is BrandsLoaded
                    ? brandsState.brands
                    : <BrandEntity>[];

                return NestedScrollView(
                  headerSliverBuilder: (context, innerBoxIsScrolled) {
                    return [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.horizontalFor(context),
                            vertical: AppSpacing.xs,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SearchContainer(
                                searchContainerModel: SearchContainerModel(
                                  icon: Iconsax.search_normal,
                                  title: l10n.searchInStore,
                                  showBackground: true,
                                  showBorder: true,
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    THelperFunctions.navigateToScreen(
                                      context,
                                      const AllProductsView(openSearch: true),
                                    );
                                  },
                                ),
                              ),
                              if (brands.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.md),
                                SectionHeading(
                                  sectionHeadingModel: SectionHeadingModel(
                                    title: l10n.featuredBrands,
                                    showActionButton: true,
                                    actionButtonTitle: l10n.viewAll,
                                    actionButtonOnPressed: () {
                                      THelperFunctions.navigateToScreen(
                                        context,
                                        const AllBrandsView(),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                GridLayout(
                                  gridLayoutModel: GridLayoutModel(
                                    itemCount: brands.length > 4
                                        ? 4
                                        : brands.length,
                                    mainAxisExtent: 78,
                                    itemBuilder: (context, index) {
                                      final brand = brands[index];
                                      final fallback =
                                          TImages.brandIcons[index %
                                              TImages.brandIcons.length];
                                      final logo =
                                          (brand.logoUrl != null &&
                                                  brand.logoUrl!.isNotEmpty)
                                              ? brand.logoUrl!
                                              : fallback;
                                      return BrandCard(
                                        brandCardModel: BrandCardModel(
                                          isVerified: true,
                                          showBorder: true,
                                          image: logo,
                                          brandName: brand.localizedName(context.localeCode),
                                          productCount: 0,
                                          onTap: () {
                                            THelperFunctions.navigateToScreen(
                                              context,
                                              BrandProductsView(
                                                brand: brand,
                                              ),
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                              ],
                            ],
                          ),
                        ),
                      ),
                      SliverAppBar(
                        automaticallyImplyLeading: false,
                        pinned: true,
                        floating: true,
                        backgroundColor: palette.background,
                        surfaceTintColor: Colors.transparent,
                        elevation: 0,
                        toolbarHeight: 0,
                        collapsedHeight: 0,
                        bottom: CustomTabBar(
                          tabBarModel: TabBarModel(
                            labelColor: palette.primary,
                            unselectedLabelColor: palette.textSecondary,
                            indicatorColor: palette.primary,
                            tabs: categories
                                .map((category) => Tab(
                                      text: _localizeCategoryName(
                                        context,
                                        category,
                                      ),
                                    ))
                                .toList(),
                          ),
                        ),
                      ),
                    ];
                  },
                  body: TabBarView(
                    children: categories.asMap().entries.map((entry) {
                      final index = entry.key;
                      final category = entry.value;
                      final brand = brands.isNotEmpty
                          ? brands[index % brands.length]
                          : null;
                      final brandLogo =
                          (brand?.logoUrl != null && brand!.logoUrl!.isNotEmpty)
                          ? brand.logoUrl!
                          : TImages.brandIcons[index %
                                TImages.brandIcons.length];

                      return CategoryTab(
                        category: category,
                        categoryTabModel: CategoryTabModel(
                          brandShowcaseModel: BrandShowcaseModel(
                            brandCardModel: BrandCardModel(
                              isVerified: true,
                              image: brandLogo,
                              brandName: brand?.name ?? l10n.appName,
                              showBorder: false,
                              onTap: brand == null
                                  ? null
                                  : () {
                                      THelperFunctions.navigateToScreen(
                                        context,
                                        BrandProductsView(brand: brand),
                                      );
                                    },
                              productCount: 0,
                            ),
                            topThreeProductsOfBrand: const [],
                          ),
                          products: const [],
                          categoryTitle: category.name,
                        ),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
