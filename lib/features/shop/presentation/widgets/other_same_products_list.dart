import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/rounded_image_view_model.dart';
import 'package:t_store/core/common/widgets/rounded_image.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';

class OtherSameProductsList extends StatelessWidget {
  const OtherSameProductsList({
    super.key,
    this.images = const [],
    this.selectedIndex = 0,
    this.onImageSelected,
  });

  final List<String> images;
  final int selectedIndex;
  final ValueChanged<int>? onImageSelected;

  @override
  Widget build(BuildContext context) {
    if (images.length <= 1) {
      return const SizedBox.shrink();
    }

    final palette = context.palette;
    final horizontal = AppSpacing.horizontalFor(context);

    return PositionedDirectional(
      end: 0,
      bottom: AppSpacing.xxl,
      start: horizontal,
      child: SizedBox(
        height: 72,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsetsDirectional.only(end: horizontal),
          itemBuilder: (context, index) {
            final imageUrl = images[index];
            final isSelected = index == selectedIndex;
            return RoundedImage(
              roundedImageModel: RoundedImageModel(
                image: imageUrl,
                isNetworkImage: imageUrl.startsWith('http'),
                width: 72,
                height: 72,
                applyImageRadius: true,
                borderRadius: AppRadius.md,
                fit: BoxFit.cover,
                border: Border.all(
                  width: isSelected ? 2 : 1,
                  color: isSelected ? palette.primary : palette.border,
                ),
                backgroundColor: palette.surface,
                padding: const EdgeInsets.all(AppSpacing.xs),
                onTap: () => onImageSelected?.call(index),
              ),
            );
          },
          separatorBuilder: (context, index) =>
              const SizedBox(width: AppSpacing.md),
          itemCount: images.length,
        ),
      ),
    );
  }
}
