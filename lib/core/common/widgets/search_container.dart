import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/search_container_view_model.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

class SearchContainer extends StatelessWidget {
  const SearchContainer({super.key, required this.searchContainerModel});

  final SearchContainerModel searchContainerModel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final label = searchContainerModel.title ?? context.l10n.searchInStore;
    final bgColor = searchContainerModel.showBackground
        ? palette.surface
        : Colors.transparent;

    return Padding(
      padding: searchContainerModel.padding,
      child: Semantics(
        button: true,
        label: label,
        child: Material(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.md),
            onTap: searchContainerModel.onPressed,
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(
                minHeight: AppSpacing.inputHeight,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: searchContainerModel.showBorder
                    ? Border.all(color: palette.border)
                    : null,
              ),
              child: Row(
                children: [
                  Icon(
                    searchContainerModel.icon,
                    color: palette.textSecondary,
                    size: AppSpacing.iconSm + 2,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      label,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: palette.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
