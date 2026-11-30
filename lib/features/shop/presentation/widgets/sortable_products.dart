import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/grid_layout_view_model.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/common/widgets/product_shimmer.dart';
import 'package:t_store/core/common/widgets/vertical_product_card.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/core/widgets/app_text_field.dart';
import 'package:t_store/features/auth/presentation/widgets/grid_layout.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/presentation/cubit/products_cubit.dart';
import 'package:t_store/features/shop/presentation/cubit/products_state.dart';
import 'package:t_store/features/shop/presentation/widgets/product_filter_bottom_sheet.dart';

class SortableProducts extends StatefulWidget {
  const SortableProducts({
    super.key,
    this.categoryId,
    this.brandId,
    this.autofocusSearch = false,
  });

  final String? categoryId;
  final String? brandId;
  final bool autofocusSearch;

  @override
  State<SortableProducts> createState() => _SortableProductsState();
}

class _SortableProductsState extends State<SortableProducts> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedSortKey = 'rating_desc';
  Timer? _debounceTimer;

  ProductFilterCriteria _filterCriteria = const ProductFilterCriteria();

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _applySort(String sortKey) {
    setState(() {
      _selectedSortKey = sortKey;
    });

    String sortBy = 'rating';
    bool ascending = false;
    switch (sortKey) {
      case 'price_asc':
        sortBy = 'price';
        ascending = true;
        break;
      case 'price_desc':
        sortBy = 'price';
        ascending = false;
        break;
      case 'newest':
        sortBy = 'created_at';
        ascending = false;
        break;
      case 'name_asc':
        sortBy = 'name';
        ascending = true;
        break;
      case 'rating_desc':
      default:
        sortBy = 'rating';
        ascending = false;
        break;
    }

    context.read<ProductsCubit>().getProducts(
      categoryId: widget.categoryId,
      brandId: widget.brandId,
      sortBy: sortBy,
      ascending: ascending,
      refresh: true,
    );
  }

  void _onSearchChanged(String query) {
    setState(() {});
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      final trimmed = query.trim();
      if (trimmed.isEmpty) {
        _applySort(_selectedSortKey);
      } else {
        context.read<ProductsCubit>().searchProducts(trimmed);
      }
    });
  }

  List<ProductEntity> _applyLocalFilters(List<ProductEntity> rawProducts) {
    return rawProducts.where((product) {
      if (_filterCriteria.onlyInStock && !product.isInStock) return false;
      if (_filterCriteria.onlyOnSale && !product.hasDiscount) return false;
      if (_filterCriteria.minRating > 0 && product.rating < _filterCriteria.minRating) return false;
      if (product.effectivePrice < _filterCriteria.minPrice) return false;
      if (_filterCriteria.maxPrice < ProductFilterCriteria.defaultMaxPrice &&
          product.effectivePrice > _filterCriteria.maxPrice) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<void> _openFilterSheet() async {
    final result = await ProductFilterBottomSheet.show(
      context,
      currentCriteria: _filterCriteria,
    );
    if (result != null) {
      setState(() {
        _filterCriteria = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;

    final sortOptions = <MapEntry<String, String>>[
      MapEntry('rating_desc', l10n.sortHighestRated),
      MapEntry('price_asc', l10n.sortPriceLowToHigh),
      MapEntry('price_desc', l10n.sortPriceHighToLow),
      MapEntry('newest', l10n.sortNewest),
      MapEntry('name_asc', l10n.sortName),
    ];

    final hasActiveFilters = _filterCriteria.hasActiveFilters;
    final activeCount = _filterCriteria.activeFiltersCount;

    return Column(
      children: [
        // 1. Search Bar
        AppTextField(
          controller: _searchController,
          autofocus: widget.autofocusSearch,
          textInputAction: TextInputAction.search,
          prefixIcon: Iconsax.search_normal,
          hintText: l10n.searchProductsHint,
          onChanged: _onSearchChanged,
          onFieldSubmitted: _onSearchChanged,
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  tooltip: l10n.clearSearchTooltip,
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _onSearchChanged('');
                  },
                )
              : null,
        ),
        const SizedBox(height: AppSpacing.sm),

        // 2. SHEIN-Style Quick Filter & Sort Controls
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              // Main Filter Button with Badge
              ActionChip(
                avatar: Icon(
                  Iconsax.filter,
                  size: 16,
                  color: hasActiveFilters ? Colors.white : palette.primary,
                ),
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'الفلاتر',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: hasActiveFilters ? Colors.white : palette.textPrimary,
                      ),
                    ),
                    if (activeCount > 0) ...[
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Text(
                          '$activeCount',
                          style: TextStyle(
                            color: palette.primary,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                backgroundColor: hasActiveFilters ? palette.primary : palette.surfaceSecondary,
                side: BorderSide(
                  color: hasActiveFilters ? palette.primary : palette.border,
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
                onPressed: _openFilterSheet,
              ),
              const SizedBox(width: AppSpacing.xs),

              // Quick Filter: Discounted Only
              FilterChip(
                label: const Text('عروض %'),
                selected: _filterCriteria.onlyOnSale,
                selectedColor: palette.primary.withValues(alpha: 0.16),
                checkmarkColor: palette.primary,
                labelStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: _filterCriteria.onlyOnSale ? FontWeight.w700 : FontWeight.w500,
                  color: _filterCriteria.onlyOnSale ? palette.primary : palette.textPrimary,
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
                side: BorderSide(
                  color: _filterCriteria.onlyOnSale ? palette.primary : palette.border,
                ),
                onSelected: (selected) {
                  HapticFeedback.selectionClick();
                  setState(() {
                    _filterCriteria = _filterCriteria.copyWith(onlyOnSale: selected);
                  });
                },
              ),
              const SizedBox(width: AppSpacing.xs),

              // Quick Filter: Top Rated 4+
              FilterChip(
                label: const Text('★ 4.0+'),
                selected: _filterCriteria.minRating >= 4.0,
                selectedColor: palette.primary.withValues(alpha: 0.16),
                checkmarkColor: palette.primary,
                labelStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: _filterCriteria.minRating >= 4.0 ? FontWeight.w700 : FontWeight.w500,
                  color: _filterCriteria.minRating >= 4.0 ? palette.primary : palette.textPrimary,
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
                side: BorderSide(
                  color: _filterCriteria.minRating >= 4.0 ? palette.primary : palette.border,
                ),
                onSelected: (selected) {
                  HapticFeedback.selectionClick();
                  setState(() {
                    _filterCriteria = _filterCriteria.copyWith(minRating: selected ? 4.0 : 0.0);
                  });
                },
              ),
              const SizedBox(width: AppSpacing.xs),

              // Quick Filter: In Stock Only
              FilterChip(
                label: const Text('متوفر فقط'),
                selected: _filterCriteria.onlyInStock,
                selectedColor: palette.primary.withValues(alpha: 0.16),
                checkmarkColor: palette.primary,
                labelStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: _filterCriteria.onlyInStock ? FontWeight.w700 : FontWeight.w500,
                  color: _filterCriteria.onlyInStock ? palette.primary : palette.textPrimary,
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
                side: BorderSide(
                  color: _filterCriteria.onlyInStock ? palette.primary : palette.border,
                ),
                onSelected: (selected) {
                  HapticFeedback.selectionClick();
                  setState(() {
                    _filterCriteria = _filterCriteria.copyWith(onlyInStock: selected);
                  });
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),

        // 3. Sorting Dropdown
        DropdownButtonFormField<String>(
          isExpanded: true,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            prefixIcon: const Icon(Iconsax.sort, size: 20),
            labelText: l10n.sortBy,
          ),
          initialValue: _selectedSortKey,
          items: sortOptions
              .map(
                (entry) => DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(
                    entry.value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: (value) {
            if (value != null) {
              _applySort(value);
            }
          },
        ),
        const SizedBox(height: AppSpacing.sectionGap),

        // 4. Products Grid with Filters Applied
        BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            if (state is ProductsLoaded) {
              final filtered = _applyLocalFilters(state.products);
              if (filtered.isEmpty) {
                return EmptyStateWidget(
                  icon: Iconsax.box_1,
                  title: hasActiveFilters
                      ? 'لا توجد منتجات تطابق الفلاتر المحددة'
                      : l10n.noProductsFound,
                  actionLabel: hasActiveFilters ? 'مسح الفلاتر' : null,
                  onAction: hasActiveFilters
                      ? () => setState(() => _filterCriteria = const ProductFilterCriteria())
                      : null,
                );
              }
              return GridLayout(
                gridLayoutModel: GridLayoutModel(
                  itemCount: filtered.length,
                  mainAxisExtent: 292,
                  itemBuilder: (context, index) =>
                      VerticalProductCard(product: filtered[index]),
                ),
              );
            } else if (state is ProductsSearchResult) {
              final filtered = _applyLocalFilters(state.products);
              if (filtered.isEmpty) {
                return EmptyStateWidget(
                  icon: Iconsax.search_normal,
                  title: l10n.noSearchResults,
                );
              }
              return GridLayout(
                gridLayoutModel: GridLayoutModel(
                  itemCount: filtered.length,
                  mainAxisExtent: 292,
                  itemBuilder: (context, index) =>
                      VerticalProductCard(product: filtered[index]),
                ),
              );
            } else if (state is ProductsError) {
              return AppErrorState(
                message: state.message,
                onRetry: () => _applySort(_selectedSortKey),
              );
            }
            return const ProductShimmer();
          },
        ),
      ],
    );
  }
}
