import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/horizontal_small_list_view_item_view_model.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/features/shop/presentation/views/sub_category_view.dart';

class HorizontalSmallListViewItem extends StatelessWidget {
  const HorizontalSmallListViewItem({super.key, required this.item});

  final HorizontalSmallListViewItemModel item;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isNetwork = item.isNetworkImage || item.image.startsWith('http');
    final circleBg = item.backgroundColor ?? palette.surface;
    final iconColor = palette.isDark && item.backgroundColor == null
        ? palette.textPrimary
        : AppColors.textPrimaryLight;

    return Semantics(
      button: true,
      label: item.title,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(end: AppSpacing.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap:
              item.onTap ??
              () => THelperFunctions.navigateToScreen(
                context,
                const SubCategoryView(),
              ),
          child: SizedBox(
            width: 72,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 56,
                  width: 56,
                  padding: isNetwork
                      ? EdgeInsets.zero
                      : const EdgeInsets.all(AppSpacing.sm + 2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: circleBg,
                    border: Border.all(
                      color: AppColors.white.withValues(alpha: 0.25),
                    ),
                  ),
                  child: ClipOval(
                    child: isNetwork
                        ? CachedNetworkImage(
                            imageUrl: item.image,
                            fit: BoxFit.cover,
                            errorWidget: (_, _, _) => Icon(
                              Icons.category_outlined,
                              color: palette.primary,
                            ),
                          )
                        : Center(
                            child: Image(
                              image: AssetImage(item.image),
                              fit: BoxFit.contain,
                              color: iconColor,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: item.textColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
