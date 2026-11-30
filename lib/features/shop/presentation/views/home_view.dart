import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/grid_layout_view_model.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/common/widgets/product_shimmer.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/common/widgets/vertical_product_card.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/theme/yemeni_patterns.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/widgets/grid_layout.dart';
import 'package:t_store/features/shop/domain/entities/flash_sale_entity.dart';
import 'package:t_store/features/shop/domain/repositories/storefront_config_repository.dart';
import 'package:t_store/features/shop/presentation/cubit/banners_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/categories_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/products_state.dart';
import 'package:t_store/features/shop/presentation/views/all_products_view.dart';
import 'package:t_store/features/shop/presentation/widgets/flash_sale_section.dart';
import 'package:t_store/features/shop/presentation/widgets/home_header_section.dart';
import 'package:t_store/features/shop/presentation/widgets/home_popular_brands_section.dart';
import 'package:t_store/features/shop/presentation/widgets/promo_banner_carousel_slider.dart';
import 'package:t_store/features/shop/presentation/widgets/yemeni_heritage_banner.dart';

class HomeViewShimmer extends StatelessWidget {
  const HomeViewShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.horizontalFor(context),
      ),
      child: const ProductShimmer(),
    );
  }
}

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  FlashSaleEntity? _activeFlashSale;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _loadHomeData();
    });
  }

  Future<void> _loadDynamicStorefront() async {
    if (!sl.isRegistered<StorefrontConfigRepository>()) return;
    final repo = sl<StorefrontConfigRepository>();
    final flashRes = await repo.getActiveFlashSale();
    await repo.getStoreSettings();
    if (!mounted) return;
    flashRes.fold((_) {}, (sale) {
      setState(() => _activeFlashSale = sale);
    });
  }

  Future<void> _loadHomeData() async {
    context.read<ProductsCubit>().getProducts(
      isFeatured: true,
      sortBy: 'rating',
      ascending: false,
      refresh: true,
    );
    await _loadDynamicStorefront();
  }

  Future<void> _refreshAll() async {
    await Future.wait([
      context.read<ProductsCubit>().getProducts(
        isFeatured: true,
        sortBy: 'rating',
        ascending: false,
        refresh: true,
      ),
      context.read<CategoriesCubit>().getCategories(),
      context.read<BannersCubit>().getBanners(),
      _loadDynamicStorefront(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final horizontal = AppSpacing.horizontalFor(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return AppScaffold(
      safeAreaTop: false,
      safeAreaBottom: false,
      dismissKeyboardOnTap: false,
      body: RefreshIndicator(
        onRefresh: _refreshAll,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              // 1. Header (Brand Identity, Delivery Location, Search, Notifications, Cart, Categories)
              const HomeHeaderSection(),
              const SizedBox(height: AppSpacing.sectionGap),

              // 2. Promotional Banners Slider
              const PromoBannerCarouselSlider(),
              const SizedBox(height: AppSpacing.sectionGap),

              // Products Bloc Consumer to distribute data across homepage sections
              BlocBuilder<ProductsCubit, ProductsState>(
                builder: (context, state) {
                  if (state is ProductsError) {
                    return AppErrorState(
                      message: state.message,
                      onRetry: _loadHomeData,
                    );
                  }

                  if (state is ProductsLoaded) {
                    if (state.products.isEmpty) {
                      return EmptyStateWidget(
                        icon: Iconsax.box_1,
                        title: l10n.noProductsFound,
                      );
                    }

                    final allProducts = state.products;
                    final discountProducts = allProducts
                        .where((p) => p.hasDiscount)
                        .toList();
                    final flashSaleList = discountProducts.isNotEmpty
                        ? discountProducts
                        : (allProducts.length > 2
                            ? allProducts.take(3).toList()
                            : allProducts);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 3. Flash Sale Section
                        FlashSaleSection(
                          products: flashSaleList,
                          flashSale: _activeFlashSale,
                        ),
                        const SizedBox(height: AppSpacing.sectionGap),

                        // Subtle Yemeni architectural separator
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                          child: YemeniDivider(),
                        ),
                        const SizedBox(height: AppSpacing.md),

                        // 4. Featured Products (منتجات مميزة)
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: horizontal),
                          child: SectionHeading(
                            sectionHeadingModel: SectionHeadingModel(
                              title: l10n.topRatedProducts,
                              showActionButton: true,
                              actionButtonOnPressed: () {
                                THelperFunctions.navigateToScreen(
                                  context,
                                  const AllProductsView(),
                                );
                              },
                              actionButtonTitle: l10n.viewAll,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: horizontal),
                          child: GridLayout(
                            gridLayoutModel: GridLayoutModel(
                              itemCount: allProducts.length > 6
                                  ? 6
                                  : allProducts.length,
                              mainAxisExtent: 292,
                              itemBuilder: (context, index) {
                                return VerticalProductCard(
                                  product: allProducts[index],
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sectionGap),

                        // 5. Authentic Yemeni Heritage Banner
                        const YemeniHeritageBanner(),
                        const SizedBox(height: AppSpacing.sectionGap),

                        // 6. Popular Brands Showcase
                        const HomePopularBrandsSection(),
                        const SizedBox(height: AppSpacing.sectionGap),

                        // 7. Recommended For You Section (if more products exist)
                        if (allProducts.length > 4) ...[
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: horizontal),
                            child: SectionHeading(
                              sectionHeadingModel: SectionHeadingModel(
                                title: l10n.recommendedForYou,
                                showActionButton: true,
                                actionButtonOnPressed: () {
                                  THelperFunctions.navigateToScreen(
                                    context,
                                    AllProductsView(
                                      title: l10n.recommendedForYou,
                                    ),
                                  );
                                },
                                actionButtonTitle: l10n.viewAll,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: horizontal),
                            child: GridLayout(
                              gridLayoutModel: GridLayoutModel(
                                itemCount: (allProducts.length - 2).clamp(1, 4),
                                mainAxisExtent: 292,
                                itemBuilder: (context, index) {
                                  final pIndex = (allProducts.length - 1 - index)
                                      .clamp(0, allProducts.length - 1);
                                  return VerticalProductCard(
                                    product: allProducts[pIndex],
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  }

                  return const HomeViewShimmer();
                },
              ),
              SizedBox(height: AppSpacing.majorSectionGap + bottomInset),
            ],
          ),
        ),
      ),
    );
  }
}
