import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/choice_chip_view_model.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';

class CustomChoiceChip extends StatelessWidget {
  const CustomChoiceChip({super.key, required this.choiceChipModel});

  final ChoiceChipModel choiceChipModel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final swatchColor = THelperFunctions.getColor(choiceChipModel.label);
    final isColor = swatchColor != null;

    if (isColor) {
      return Semantics(
        button: true,
        selected: choiceChipModel.selected,
        label: choiceChipModel.label,
        child: Tooltip(
          message: choiceChipModel.label,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () =>
                choiceChipModel.onSelected?.call(!choiceChipModel.selected),
            child: Container(
              width: 44,
              height: 44,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: choiceChipModel.selected
                      ? palette.primary
                      : palette.border,
                  width: choiceChipModel.selected ? 2 : 1,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: swatchColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: palette.border.withValues(alpha: 0.7),
                  ),
                ),
                child: choiceChipModel.selected
                    ? Icon(
                        Icons.check,
                        size: 16,
                        color: swatchColor.computeLuminance() > 0.6
                            ? AppColors.black
                            : AppColors.white,
                      )
                    : null,
              ),
            ),
          ),
        ),
      );
    }

    return ChoiceChip(
      label: Text(choiceChipModel.label),
      selected: choiceChipModel.selected,
      onSelected: choiceChipModel.onSelected,
      backgroundColor: palette.surface,
      selectedColor: palette.primary,
      side: BorderSide(
        color: choiceChipModel.selected ? palette.primary : palette.border,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: choiceChipModel.selected ? AppColors.white : palette.textPrimary,
      ),
      showCheckmark: false,
    );
  }
}
