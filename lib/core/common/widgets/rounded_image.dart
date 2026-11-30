import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/rounded_image_view_model.dart';
import 'package:t_store/core/widgets/app_cached_image.dart';

class RoundedImage extends StatelessWidget {
  const RoundedImage({super.key, required this.roundedImageModel});

  final RoundedImageModel roundedImageModel;

  @override
  Widget build(BuildContext context) {
    final radius = roundedImageModel.applyImageRadius
        ? BorderRadius.circular(roundedImageModel.borderRadius)
        : null;

    final Widget imageWidget = AppCachedImage(
      imageUrl: roundedImageModel.image,
      width: roundedImageModel.width,
      height: roundedImageModel.height,
      fit: roundedImageModel.fit ?? BoxFit.cover,
      borderRadius: radius,
      errorIcon: Iconsax.image,
    );

    final content = Container(
      width: roundedImageModel.width,
      height: roundedImageModel.height,
      padding: roundedImageModel.padding,
      decoration: BoxDecoration(
        border: roundedImageModel.border,
        borderRadius: radius,
        color: roundedImageModel.backgroundColor,
      ),
      child: imageWidget,
    );

    if (roundedImageModel.onTap == null) {
      return content;
    }

    return InkWell(
      borderRadius: BorderRadius.circular(roundedImageModel.borderRadius),
      onTap: roundedImageModel.onTap,
      child: content,
    );
  }
}
