import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/rounded_image_view_model.dart';
import 'package:t_store/core/common/widgets/rounded_image.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/personalization/presentation/view_models/user_profile_tile_model.dart';

class UserProfileTile extends StatelessWidget {
  const UserProfileTile({super.key, required this.userProfileTileModel});

  final UserProfileTileModel userProfileTileModel;

  @override
  Widget build(BuildContext context) {
    final isNetwork = userProfileTileModel.leading.startsWith('http');

    return ListTile(
      onTap: userProfileTileModel.onTap,
      leading: RoundedImage(
        roundedImageModel: RoundedImageModel(
          image: userProfileTileModel.leading,
          isNetworkImage: isNetwork,
          applyImageRadius: true,
          borderRadius: 25,
          fit: BoxFit.cover,
          width: 50,
          height: 50,
          padding: EdgeInsets.zero,
        ),
      ),
      title: Text(
        userProfileTileModel.title,
        style: Theme.of(
          context,
        ).textTheme.titleLarge?.copyWith(color: AppColors.white),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        userProfileTileModel.subtitle,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.white.withValues(alpha: 0.85),
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: IconButton(
        tooltip: context.l10n.profileTitle,
        onPressed: userProfileTileModel.onTap,
        icon: Icon(userProfileTileModel.trailing, color: AppColors.white),
      ),
    );
  }
}
