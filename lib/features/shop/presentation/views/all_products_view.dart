import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:t_store/features/shop/presentation/widgets/sortable_products.dart';

class AllProductsView extends StatelessWidget {
  const AllProductsView({
    super.key,
    this.title,
    this.categoryId,
    this.brandId,
    this.openSearch = false,
  });

  final String? title;
  final String? categoryId;
  final String? brandId;
  final bool openSearch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocProvider<ProductsCubit>(
      create: (_) => sl<ProductsCubit>()
        ..getProducts(
          categoryId: categoryId,
          brandId: brandId,
          sortBy: 'rating',
          ascending: false,
          refresh: true,
        ),
      child: AppScaffold(
        appBar: CustomAppBar(
          appBarModel: AppBarModel(
            title: Text(title ?? l10n.allProducts),
            hasArrowBack: true,
          ),
        ),
        body: SingleChildScrollView(
          padding: AppSpacing.pagePadding(context),
          child: SortableProducts(
            categoryId: categoryId,
            brandId: brandId,
            autofocusSearch: openSearch,
          ),
        ),
      ),
    );
  }
}
