import 'package:flutter/material.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/features/personalization/presentation/view_models/settings_menu_tile_model.dart';
import 'package:t_store/features/personalization/presentation/widgets/settings_menu_tile.dart';

class SettingsMenuTileList extends StatelessWidget {
  const SettingsMenuTileList({super.key, required this.settingsMenuTiles});

  final List<SettingsMenuTileModel> settingsMenuTiles;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: ListView.separated(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: settingsMenuTiles.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (_, index) =>
            SettingsMenuTile(settingsMenuTileModel: settingsMenuTiles[index]),
      ),
    );
  }
}
