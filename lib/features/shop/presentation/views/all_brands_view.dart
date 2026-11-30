import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/view_models/brand_card_view_model.dart';
import 'package:t_store/core/common/view_models/grid_layout_view_model.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/brand_card.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/common/widgets/product_shimmer.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/widgets/grid_layout.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_state.dart';
import 'package:t_store/features/shop/presentation/views/brand_products_view.dart';

class AllBrandsView extends StatefulWidget {
  const AllBrandsView({super.key});

  @override
  State<AllBrandsView> createState() => _AllBrandsViewState();
}

class _AllBrandsViewState extends State<AllBrandsView> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<BrandsCubit>();
    if (cubit.state is BrandsInitial) {
      cubit.getBrands();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AppScaffold(
      dismissKeyboardOnTap: false,
      appBar: CustomAppBar(
        appBarModel: AppBarModel(
          title: Text(l10n.allBrands),
          hasArrowBack: true,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => context.read<BrandsCubit>().getBrands(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: AppSpacing.pagePadding(context),
          child: Column(
            children: [
              SectionHeading(
                sectionHeadingModel: SectionHeadingModel(
                  title: l10n.allBrands,
                  showActionButton: false,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              BlocBuilder<BrandsCubit, BrandsState>(
                builder: (context, state) {
                  if (state is BrandsLoading || state is BrandsInitial) {
                    return const ProductShimmer();
                  }
                  if (state is BrandsError) {
                    return AppErrorState(
                      title: l10n.allBrands,
                      message: state.message,
                      onRetry: () => context.read<BrandsCubit>().getBrands(),
                    );
                  }
                  final brands = state is BrandsLoaded
                      ? state.brands
                      : const [];
                  if (brands.isEmpty) {
                    return EmptyStateWidget(
                      icon: Iconsax.shop,
                      title: l10n.allBrands,
                      subtitle: l10n.noBrandsFound,
                    );
                  }
                  return GridLayout(
                    gridLayoutModel: GridLayoutModel(
                      itemCount: brands.length,
                      mainAxisExtent: 80,
                      itemBuilder: (context, index) {
                        final brand = brands[index];
                        final fallback = TImages
                            .brandIcons[index % TImages.brandIcons.length];
                        final logo =
                            (brand.logoUrl != null && brand.logoUrl!.isNotEmpty)
                            ? brand.logoUrl!
                            : fallback;
                        return BrandCard(
                          brandCardModel: BrandCardModel(
                            onTap: () {
                              THelperFunctions.navigateToScreen(
                                context,
                                BrandProductsView(brand: brand),
                              );
                            },
                            showBorder: true,
                            productCount: 0,
                            brandName: brand.name,
                            image: logo,
                          ),
                        );
                      },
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
