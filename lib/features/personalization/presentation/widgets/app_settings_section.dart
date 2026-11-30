import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/personalization/presentation/view_models/settings_menu_tile_model.dart';
import 'package:t_store/features/personalization/presentation/widgets/settings_menu_tile_list.dart';

class AppSettingsSection extends StatelessWidget {
  const AppSettingsSection({super.key, required this.appSettingsTiles});

  final List<SettingsMenuTileModel> appSettingsTiles;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        SectionHeading(
          sectionHeadingModel: SectionHeadingModel(
            title: l10n.appSettings,
            showActionButton: false,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SettingsMenuTileList(settingsMenuTiles: appSettingsTiles),
      ],
    );
  }
}
