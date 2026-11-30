import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/rounded_image_view_model.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/rounded_image.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/features/personalization/presentation/view_models/profile_entity_tile_model.dart';
import 'package:t_store/features/personalization/presentation/widgets/profile_entity_tile_list.dart';

class ProfileInformationSection extends StatelessWidget {
  const ProfileInformationSection({
    super.key,
    required this.profileInformation,
    this.avatarUrl,
    this.onChangePicture,
  });

  final List<ProfileEntityTileModel> profileInformation;
  final String? avatarUrl;
  final VoidCallback? onChangePicture;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final resolvedAvatar = (avatarUrl != null && avatarUrl!.trim().isNotEmpty)
        ? avatarUrl!.trim()
        : TImages.user;

    return Column(
      children: [
        Center(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: palette.border, width: 1.5),
                ),
                child: RoundedImage(
                  roundedImageModel: RoundedImageModel(
                    image: resolvedAvatar,
                    isNetworkImage: resolvedAvatar.startsWith('http'),
                    applyImageRadius: true,
                    borderRadius: 44,
                    fit: BoxFit.cover,
                    width: 84,
                    height: 84,
                    onTap: onChangePicture,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              AppButton.text(
                label: l10n.changeProfilePicture,
                onPressed: onChangePicture ?? () {},
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SectionHeading(
          sectionHeadingModel: SectionHeadingModel(
            title: l10n.profileInformation,
            showActionButton: false,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        ProfileEntityTileList(profileEntityTileModelList: profileInformation),
      ],
    );
  }
}
