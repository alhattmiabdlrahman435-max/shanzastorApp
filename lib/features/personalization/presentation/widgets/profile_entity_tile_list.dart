import 'package:flutter/material.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/features/personalization/presentation/view_models/profile_entity_tile_model.dart';
import 'package:t_store/features/personalization/presentation/widgets/profile_entity_tile.dart';

class ProfileEntityTileList extends StatelessWidget {
  const ProfileEntityTileList({
    super.key,
    required this.profileEntityTileModelList,
  });

  final List<ProfileEntityTileModel> profileEntityTileModelList;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: ListView.separated(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: profileEntityTileModelList.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (_, index) => ProfileEntityTile(
          profileEntityTileModel: profileEntityTileModelList[index],
        ),
      ),
    );
  }
}
