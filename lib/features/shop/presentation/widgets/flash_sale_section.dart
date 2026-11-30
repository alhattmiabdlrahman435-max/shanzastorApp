import 'dart:async';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/widgets/vertical_product_card.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/shop/domain/entities/flash_sale_entity.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/presentation/views/all_products_view.dart';

/// Modern Flash Sales section with isolated timer repaint boundary to prevent
/// product card rebuilds and ensure silky 60/120fps scrolling.
class FlashSaleSection extends StatelessWidget {
  const FlashSaleSection({
    super.key,
    required this.products,
    this.flashSale,
  });

  final List<ProductEntity> products;
  final FlashSaleEntity? flashSale;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final horizontal = AppSpacing.horizontalFor(context);

    if (flashSale != null && flashSale!.items.isEmpty && products.isEmpty) {
      return const SizedBox.shrink();
    }
    if (flashSale == null && products.isEmpty) return const SizedBox.shrink();

    final displayProducts = (flashSale != null && flashSale!.items.isNotEmpty)
        ? flashSale!.items
              .where((item) => item.product != null)
              .map(
                (item) => item.product!.copyWith(
                  salePrice: item.flashPrice,
                ),
              )
              .toList()
        : products;
    if (displayProducts.isEmpty) return const SizedBox.shrink();

    final sectionTitle = (flashSale != null && flashSale!.title.isNotEmpty)
        ? flashSale!.title
        : l10n.flashSale;

    final textScale =
        MediaQuery.textScalerOf(context).scale(1.0).clamp(1.0, 2.0);
    final listHeight = 295.0 + (textScale - 1.0) * 40.0;
    final cardWidth = 175.0 + (textScale - 1.0) * 24.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: palette.secondarySoft,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Iconsax.flash_15,
                            size: 16,
                            color: palette.secondary,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            sectionTitle,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {
                      THelperFunctions.navigateToScreen(
                        context,
                        AllProductsView(title: l10n.flashSale),
                      );
                    },
                    child: Text(
                      l10n.viewAll,
                      style: TextStyle(
                        color: palette.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              _IsolatedCountdownTimer(endsAt: flashSale?.endsAt),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: listHeight,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: horizontal),
            scrollDirection: Axis.horizontal,
            itemCount: displayProducts.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
            itemBuilder: (context, index) {
              return SizedBox(
                width: cardWidth,
                child: VerticalProductCard(product: displayProducts[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// An isolated countdown timer widget that confines ticker repaints
/// to this micro-component without causing any parent or sibling rebuilds.
class _IsolatedCountdownTimer extends StatefulWidget {
  const _IsolatedCountdownTimer({this.endsAt});

  final DateTime? endsAt;

  @override
  State<_IsolatedCountdownTimer> createState() =>
      _IsolatedCountdownTimerState();
}

class _IsolatedCountdownTimerState extends State<_IsolatedCountdownTimer> {
  late Duration _remaining;
  Timer? _timer;

  Duration _computeInitialRemaining() {
    if (widget.endsAt != null) {
      final diff = widget.endsAt!.toUtc().difference(DateTime.now().toUtc());
      return diff.isNegative ? Duration.zero : diff;
    }
    return const Duration(hours: 14, minutes: 32, seconds: 45);
  }

  @override
  void initState() {
    super.initState();
    _remaining = _computeInitialRemaining();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_remaining.inSeconds > 0) {
        setState(() {
          _remaining = _remaining - const Duration(seconds: 1);
        });
      }
    });
  }

  @override
  void didUpdateWidget(covariant _IsolatedCountdownTimer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.endsAt != widget.endsAt) {
      _remaining = _computeInitialRemaining();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _twoDigits(int n) => n.toString().padLeft(2, '0');

  Widget _buildTimeBox(BuildContext context, String value, String unit) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: palette.isDark
            ? palette.surfaceMuted
            : AppColors.secondarySoftLight,
        borderRadius: BorderRadius.circular(AppRadius.xs),
        border: Border.all(
          color: palette.secondary.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              color: palette.secondary,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 2),
          Text(
            unit,
            style: TextStyle(
              color: palette.textSecondary,
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final hours = _twoDigits(_remaining.inHours);
    final minutes = _twoDigits(_remaining.inMinutes.remainder(60));
    final seconds = _twoDigits(_remaining.inSeconds.remainder(60));

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 6,
      runSpacing: 4,
      children: [
        Text(
          '${l10n.flashSaleEndsIn}:',
          style: TextStyle(
            fontSize: 11,
            color: palette.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTimeBox(context, hours, 'س'),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 2),
              child: Text(':', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
            _buildTimeBox(context, minutes, 'د'),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 2),
              child: Text(':', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
            _buildTimeBox(context, seconds, 'ث'),
          ],
        ),
      ],
    );
  }
}
