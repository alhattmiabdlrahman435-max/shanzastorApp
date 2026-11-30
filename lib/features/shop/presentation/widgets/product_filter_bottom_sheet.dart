import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';

class ProductFilterCriteria {
  final double minPrice;
  final double maxPrice;
  final double minRating;
  final bool onlyInStock;
  final bool onlyOnSale;

  static const double defaultMaxPrice = 50000.0;

  const ProductFilterCriteria({
    this.minPrice = 0.0,
    this.maxPrice = defaultMaxPrice,
    this.minRating = 0.0,
    this.onlyInStock = false,
    this.onlyOnSale = false,
  });

  bool get hasActiveFilters =>
      minPrice > 0 ||
      maxPrice < defaultMaxPrice ||
      minRating > 0 ||
      onlyInStock ||
      onlyOnSale;

  int get activeFiltersCount {
    int count = 0;
    if (minPrice > 0 || maxPrice < defaultMaxPrice) count++;
    if (minRating > 0) count++;
    if (onlyInStock) count++;
    if (onlyOnSale) count++;
    return count;
  }

  ProductFilterCriteria copyWith({
    double? minPrice,
    double? maxPrice,
    double? minRating,
    bool? onlyInStock,
    bool? onlyOnSale,
  }) {
    return ProductFilterCriteria(
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      minRating: minRating ?? this.minRating,
      onlyInStock: onlyInStock ?? this.onlyInStock,
      onlyOnSale: onlyOnSale ?? this.onlyOnSale,
    );
  }
}

class ProductFilterBottomSheet extends StatefulWidget {
  const ProductFilterBottomSheet({
    super.key,
    required this.initialCriteria,
    required this.onApply,
  });

  final ProductFilterCriteria initialCriteria;
  final ValueChanged<ProductFilterCriteria> onApply;

  static Future<ProductFilterCriteria?> show(
    BuildContext context, {
    required ProductFilterCriteria currentCriteria,
  }) {
    return showModalBottomSheet<ProductFilterCriteria>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ProductFilterBottomSheet(
        initialCriteria: currentCriteria,
        onApply: (criteria) => Navigator.of(context).pop(criteria),
      ),
    );
  }

  @override
  State<ProductFilterBottomSheet> createState() =>
      _ProductFilterBottomSheetState();
}

class _ProductFilterBottomSheetState extends State<ProductFilterBottomSheet> {
  late RangeValues _priceRange;
  late double _selectedRating;
  late bool _onlyInStock;
  late bool _onlyOnSale;

  @override
  void initState() {
    super.initState();
    _priceRange = RangeValues(
      widget.initialCriteria.minPrice,
      widget.initialCriteria.maxPrice,
    );
    _selectedRating = widget.initialCriteria.minRating;
    _onlyInStock = widget.initialCriteria.onlyInStock;
    _onlyOnSale = widget.initialCriteria.onlyOnSale;
  }

  void _reset() {
    HapticFeedback.lightImpact();
    setState(() {
      _priceRange = const RangeValues(0.0, ProductFilterCriteria.defaultMaxPrice);
      _selectedRating = 0.0;
      _onlyInStock = false;
      _onlyOnSale = false;
    });
  }

  void _apply() {
    HapticFeedback.mediumImpact();
    final criteria = ProductFilterCriteria(
      minPrice: _priceRange.start,
      maxPrice: _priceRange.end,
      minRating: _selectedRating,
      onlyInStock: _onlyInStock,
      onlyOnSale: _onlyOnSale,
    );
    widget.onApply(criteria);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final locale = context.localeCode;

    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border.all(color: palette.border, width: 1),
      ),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        MediaQuery.of(context).padding.bottom + AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: palette.borderStrong,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.xs),
                    decoration: BoxDecoration(
                      color: palette.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Icon(Iconsax.filter, color: palette.primary, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'تصفية المنتجات المتقدمة',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
              TextButton(
                onPressed: _reset,
                child: Text(
                  'إعادة ضبط',
                  style: TextStyle(
                    color: palette.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const Divider(),
          const SizedBox(height: AppSpacing.sm),

          // 1. Price Range Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'نطاق السعر',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              Text(
                '${TFormatter.formatCurrency(_priceRange.start, locale: locale)} - ${TFormatter.formatCurrency(_priceRange.end, locale: locale)}',
                style: TextStyle(
                  color: palette.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          RangeSlider(
            values: _priceRange,
            min: 0,
            max: ProductFilterCriteria.defaultMaxPrice,
            divisions: 50,
            activeColor: palette.primary,
            inactiveColor: palette.surfaceSecondary,
            labels: RangeLabels(
              TFormatter.formatNumber(_priceRange.start, locale: locale),
              TFormatter.formatNumber(_priceRange.end, locale: locale),
            ),
            onChanged: (values) {
              setState(() {
                _priceRange = values;
              });
            },
          ),
          const SizedBox(height: AppSpacing.md),

          // 2. Minimum Rating Section
          Text(
            'التقييم',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              _RatingChip(
                label: 'الكل',
                isSelected: _selectedRating == 0.0,
                onTap: () => setState(() => _selectedRating = 0.0),
              ),
              const SizedBox(width: AppSpacing.sm),
              _RatingChip(
                label: '3.0+ ★',
                isSelected: _selectedRating == 3.0,
                onTap: () => setState(() => _selectedRating = 3.0),
              ),
              const SizedBox(width: AppSpacing.sm),
              _RatingChip(
                label: '4.0+ ★',
                isSelected: _selectedRating == 4.0,
                onTap: () => setState(() => _selectedRating = 4.0),
              ),
              const SizedBox(width: AppSpacing.sm),
              _RatingChip(
                label: '4.5+ ★',
                isSelected: _selectedRating == 4.5,
                onTap: () => setState(() => _selectedRating = 4.5),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // 3. Status Switches (On Sale & In Stock)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            decoration: BoxDecoration(
              color: palette.surfaceSecondary.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: palette.border),
            ),
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'عروض وتخفيضات فقط 🏷️',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  value: _onlyOnSale,
                  activeTrackColor: palette.primary,
                  onChanged: (val) => setState(() => _onlyOnSale = val),
                ),
                const Divider(height: 1),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'المتوفر في المخزون فقط 📦',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  value: _onlyInStock,
                  activeTrackColor: palette.primary,
                  onChanged: (val) => setState(() => _onlyInStock = val),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // 4. Submit Button
          AppButton.primary(
            label: 'تطبيق التصفية',
            icon: Iconsax.tick_circle,
            onPressed: _apply,
          ),
        ],
      ),
    );
  }
}

class _RatingChip extends StatelessWidget {
  const _RatingChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Expanded(
      child: InkWell(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? palette.primary
                : palette.surfaceSecondary.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: isSelected ? palette.primary : palette.border,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.white : palette.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
