import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.sectionHeadingModel});

  final SectionHeadingModel sectionHeadingModel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final titleText = Text(
      sectionHeadingModel.title,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        color: sectionHeadingModel.textColor ?? palette.textPrimary,
      ),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    );

    if (!sectionHeadingModel.showActionButton) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: titleText,
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: titleText),
        SizedBox(width: AppSpacing.sm),
        Flexible(
          child: TextButton(
            onPressed: sectionHeadingModel.actionButtonOnPressed,
            child: Text(
              sectionHeadingModel.actionButtonTitle ?? context.l10n.viewAll,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
