import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/common/view_models/brand_card_view_model.dart';
import 'package:t_store/core/common/widgets/brand_card.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/brands_state.dart';
import 'package:t_store/features/shop/presentation/views/all_brands_view.dart';
import 'package:t_store/features/shop/presentation/views/brand_products_view.dart';

/// Horizontal showcase of popular commercial brands on the home screen.
class HomePopularBrandsSection extends StatefulWidget {
  const HomePopularBrandsSection({super.key});

  @override
  State<HomePopularBrandsSection> createState() =>
      _HomePopularBrandsSectionState();
}

class _HomePopularBrandsSectionState extends State<HomePopularBrandsSection> {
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
    final horizontal = AppSpacing.horizontalFor(context);
    final textScale = MediaQuery.textScalerOf(context).scale(1.0).clamp(1.0, 2.0);
    final listHeight = 88.0 + (textScale - 1.0) * 36.0;
    final cardWidth = 176.0 + (textScale - 1.0) * 44.0;

    return BlocBuilder<BrandsCubit, BrandsState>(
      builder: (context, state) {
        if (state is! BrandsLoaded || state.brands.isEmpty) {
          return const SizedBox.shrink();
        }

        final brands = state.brands;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontal),
              child: SectionHeading(
                sectionHeadingModel: SectionHeadingModel(
                  title: l10n.popularBrands,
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
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: listHeight,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: horizontal),
                scrollDirection: Axis.horizontal,
                itemCount: brands.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: AppSpacing.md),
                itemBuilder: (context, index) {
                  final brand = brands[index];
                  final fallbackLogo =
                      TImages.brandIcons[index % TImages.brandIcons.length];
                  final logo = (brand.logoUrl != null &&
                          brand.logoUrl!.isNotEmpty)
                      ? brand.logoUrl!
                      : fallbackLogo;

                  return SizedBox(
                    width: cardWidth,
                    child: BrandCard(
                      brandCardModel: BrandCardModel(
                        brandName: brand.name,
                        image: logo,
                        productCount: 0,
                        showBorder: true,
                        onTap: () {
                          THelperFunctions.navigateToScreen(
                            context,
                            BrandProductsView(brand: brand),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
