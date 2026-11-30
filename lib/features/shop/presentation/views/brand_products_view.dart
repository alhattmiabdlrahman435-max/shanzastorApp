import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/view_models/brand_card_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/brand_card.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/features/shop/domain/entities/brand_entity.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/products_state.dart';
import 'package:t_store/features/shop/presentation/widgets/sortable_products.dart';

class BrandProductsView extends StatelessWidget {
  const BrandProductsView({super.key, this.brand});

  final BrandEntity? brand;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final title = brand?.name ?? l10n.allBrands;
    final logo = (brand?.logoUrl != null && brand!.logoUrl!.isNotEmpty)
        ? brand!.logoUrl!
        : TImages.nikeLogo;

    return BlocProvider<ProductsCubit>(
      create: (_) => sl<ProductsCubit>()
        ..getProducts(
          brandId: brand?.id,
          sortBy: 'rating',
          ascending: false,
          refresh: true,
        ),
      child: AppScaffold(
        appBar: CustomAppBar(
          appBarModel: AppBarModel(title: Text(title), hasArrowBack: true),
        ),
        body: SingleChildScrollView(
          padding: AppSpacing.pagePadding(context),
          child: Column(
            children: [
              BlocBuilder<ProductsCubit, ProductsState>(
                builder: (context, state) {
                  final count = state is ProductsLoaded
                      ? state.products.length
                      : 0;
                  return BrandCard(
                    brandCardModel: BrandCardModel(
                      productCount: count,
                      showBorder: true,
                      brandName: title,
                      image: logo,
                    ),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.sectionGap),
              SortableProducts(brandId: brand?.id),
            ],
          ),
        ),
      ),
    );
  }
}
