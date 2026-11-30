import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_colors.dart';

class TLoadingIndicator extends StatelessWidget {
  const TLoadingIndicator({super.key, this.size = 36.0, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final indicatorColor = color ?? palette.primary;

    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator.adaptive(
        strokeWidth: 3.0,
        valueColor: AlwaysStoppedAnimation<Color>(indicatorColor),
        backgroundColor: palette.surfaceMuted,
      ),
    );
  }
}
