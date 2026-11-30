import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

class ReadMore extends StatelessWidget {
  const ReadMore({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final actionStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
      color: palette.primary,
      fontWeight: FontWeight.w600,
    );

    return ReadMoreText(
      text,
      trimLines: 3,
      trimExpandedText: ' ${context.l10n.showLess}',
      trimMode: TrimMode.Line,
      trimCollapsedText: ' ${context.l10n.showMore}',
      style: Theme.of(
        context,
      ).textTheme.bodyMedium?.copyWith(color: palette.textSecondary),
      moreStyle: actionStyle,
      lessStyle: actionStyle,
    );
  }
}
