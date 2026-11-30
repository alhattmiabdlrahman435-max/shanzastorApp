import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';

/// Ultra-modern luxury SHEIN-style attribute selector with:
/// - Visual circular color swatches with active ring elevation
/// - Pill size selectors with interactive size guide modal
/// - Stock urgency indicators
class ProductAttributes extends StatelessWidget {
  const ProductAttributes({
    super.key,
    this.product,
    this.selectedAttributes = const {},
    this.onAttributeSelected,
  });

  final ProductEntity? product;
  final Map<String, dynamic> selectedAttributes;
  final void Function(String key, dynamic value)? onAttributeSelected;

  static const Map<String, Color> _colorMap = {
    'red': Colors.red,
    'أحمر': Colors.red,
    'blue': Colors.blue,
    'أزرق': Colors.blue,
    'green': Colors.green,
    'أخضر': Colors.green,
    'black': Colors.black,
    'أسود': Colors.black,
    'white': Colors.white,
    'أبيض': Colors.white,
    'yellow': Colors.amber,
    'أصفر': Colors.amber,
    'pink': Colors.pinkAccent,
    'وردي': Colors.pinkAccent,
    'purple': Colors.purple,
    'بنفسجي': Colors.purple,
    'brown': Color(0xFF654321),
    'بني': Color(0xFF654321),
    'grey': Colors.grey,
    'رمادي': Colors.grey,
    'gray': Colors.grey,
    'beige': Color(0xFFF5F5DC),
    'بيج': Color(0xFFF5F5DC),
    'navy': Color(0xFF000080),
    'كحلي': Color(0xFF000080),
    'orange': Colors.orange,
    'برتقالي': Colors.orange,
  };

  Color? _resolveColor(String value) {
    final clean = value.toLowerCase().trim();
    if (_colorMap.containsKey(clean)) {
      return _colorMap[clean];
    }
    for (final entry in _colorMap.entries) {
      if (clean.contains(entry.key)) {
        return entry.value;
      }
    }
    return null;
  }

  bool _isColorAttribute(String key) {
    final lower = key.toLowerCase().trim();
    return lower == 'color' || lower == 'colors' || lower == 'اللون' || lower == 'الوان';
  }

  bool _isSizeAttribute(String key) {
    final lower = key.toLowerCase().trim();
    return lower == 'size' || lower == 'sizes' || lower == 'المقاس' || lower == 'المقاسات';
  }

  void _showSizeGuide(BuildContext context) {
    HapticFeedback.lightImpact();
    final palette = context.palette;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          border: Border.all(color: palette.border),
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
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: palette.borderStrong,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Icon(Iconsax.ruler, color: palette.primary, size: 22),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  'دليل المقاسات المعتمد (سم)',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Table(
              border: TableBorder.all(color: palette.border, borderRadius: BorderRadius.circular(AppRadius.sm)),
              children: [
                TableRow(
                  decoration: BoxDecoration(color: palette.surfaceSecondary),
                  children: const [
                    Padding(padding: EdgeInsets.all(8), child: Text('المقاس', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700))),
                    Padding(padding: EdgeInsets.all(8), child: Text('محيط الصدر', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700))),
                    Padding(padding: EdgeInsets.all(8), child: Text('محيط الخصر', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700))),
                    Padding(padding: EdgeInsets.all(8), child: Text('الطول', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700))),
                  ],
                ),
                const TableRow(children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('S', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('86-90', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('66-70', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('95', textAlign: TextAlign.center)),
                ]),
                const TableRow(children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('M', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('90-95', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('70-75', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('98', textAlign: TextAlign.center)),
                ]),
                const TableRow(children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('L', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('95-100', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('75-80', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('100', textAlign: TextAlign.center)),
                ]),
                const TableRow(children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('XL', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('100-106', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('80-86', textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('102', textAlign: TextAlign.center)),
                ]),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final attributes = product?.attributes;
    if (attributes == null || attributes.isEmpty) {
      return const SizedBox.shrink();
    }

    final palette = context.palette;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.sm),
        ...attributes.entries.map((entry) {
          final rawValues = entry.value;
          final values = rawValues is List
              ? rawValues.map((e) => e.toString()).toList()
              : [rawValues.toString()];

          final isColor = _isColorAttribute(entry.key);
          final isSize = _isSizeAttribute(entry.key);
          final heading = isColor
              ? l10n.colors
              : (isSize ? l10n.sizes : entry.key);
          final selectedValue = selectedAttributes[entry.key]?.toString();

          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            heading,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          if (selectedValue != null && selectedValue.isNotEmpty) ...[
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              ': $selectedValue',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: palette.primary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (isSize)
                      InkWell(
                        onTap: () => _showSizeGuide(context),
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Iconsax.ruler, size: 14, color: palette.primary),
                              const SizedBox(width: 4),
                              Text(
                                'دليل المقاسات',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: palette.primary,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),

                // Choice Items (Swatches or Chips)
                if (isColor)
                  Wrap(
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.sm,
                    children: values.map((option) {
                      final isSelected = selectedValue == option;
                      final swatchColor = _resolveColor(option) ?? palette.surfaceSecondary;
                      final isLight = swatchColor.computeLuminance() > 0.6;

                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onAttributeSelected?.call(entry.key, option);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected ? palette.primary : Colors.transparent,
                              width: 2.0,
                            ),
                          ),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: swatchColor,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isLight ? palette.border : Colors.transparent,
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: isSelected
                                ? Icon(
                                    Icons.check,
                                    size: 16,
                                    color: isLight ? Colors.black87 : Colors.white,
                                  )
                                : null,
                          ),
                        ),
                      );
                    }).toList(),
                  )
                else
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: values.map((option) {
                      final isSelected = selectedValue == option;
                      return InkWell(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onAttributeSelected?.call(entry.key, option);
                        },
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          constraints: const BoxConstraints(minWidth: 44, minHeight: 36),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? palette.primary
                                : palette.surfaceSecondary.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            border: Border.all(
                              color: isSelected ? palette.primary : palette.border,
                              width: isSelected ? 1.5 : 1.0,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            option,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                              color: isSelected ? Colors.white : palette.textPrimary,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
