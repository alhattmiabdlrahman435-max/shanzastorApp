import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/widgets/app_app_bar.dart';

/// Backward-compatible wrapper delegating to centralized [AppAppBar].
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, required this.appBarModel});

  final AppBarModel appBarModel;

  @override
  Widget build(BuildContext context) {
    return AppAppBar(
      titleWidget: appBarModel.title,
      showBackButton: appBarModel.hasArrowBack ?? false,
      leadingIcon: appBarModel.leadingIcon,
      onLeadingPressed: appBarModel.hasArrowBack == true
          ? null
          : appBarModel.leadingOnPressed,
      actions: appBarModel.actions,
      centerTitle: appBarModel.centerTitle,
      padding: appBarModel.padding,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(AppSpacing.appBarHeight);
}
