import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/grid_layout_view_model.dart';
import 'package:t_store/core/theme/app_spacing.dart';

class GridLayout extends StatelessWidget {
  const GridLayout({super.key, required this.gridLayoutModel});

  final GridLayoutModel gridLayoutModel;

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(
      context,
    ).scale(1.0).clamp(1.0, 2.0);
    final baseExtent = gridLayoutModel.mainAxisExtent;
    final adaptiveExtent = baseExtent + (textScale - 1.0) * 84.0;

    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: gridLayoutModel.itemCount,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        mainAxisExtent: adaptiveExtent,
        crossAxisCount: 2,
      ),
      itemBuilder: gridLayoutModel.itemBuilder,
    );
  }
}
