import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      children: [
        Expanded(child: Divider(color: palette.border, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(text, style: Theme.of(context).textTheme.labelMedium),
        ),
        Expanded(child: Divider(color: palette.border, thickness: 1)),
      ],
    );
  }
}
