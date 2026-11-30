import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';
import 'package:t_store/features/personalization/presentation/view_models/user_profile_tile_model.dart';
import 'package:t_store/features/personalization/presentation/views/profile_view.dart';
import 'package:t_store/features/personalization/presentation/widgets/user_profile_tile.dart';

class SettingsViewHeaderSection extends StatelessWidget {
  const SettingsViewHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isAuthenticated = state is AuthAuthenticated;
        final String title;
        final String subtitle;
        String avatar = TImages.user;

        if (state is AuthAuthenticated) {
          title =
              (state.user.fullName != null && state.user.fullName!.isNotEmpty)
              ? state.user.fullName!
              : state.user.email;
          subtitle = state.user.email;
          if (state.user.avatarUrl != null &&
              state.user.avatarUrl!.isNotEmpty) {
            avatar = state.user.avatarUrl!;
          }
        } else {
          title = l10n.guestUser;
          subtitle = l10n.guestAccountSubtitle;
        }

        return Column(
          children: [
            CustomAppBar(
              appBarModel: AppBarModel(
                title: Text(
                  l10n.accountTitle,
                  style: Theme.of(
                    context,
                  ).textTheme.headlineSmall?.copyWith(color: AppColors.white),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            UserProfileTile(
              userProfileTileModel: UserProfileTileModel(
                title: title,
                subtitle: subtitle,
                onTap: () {
                  if (!isAuthenticated) {
                    context.read<AuthCubit>().signOut();
                    THelperFunctions.navigateReplacementToScreen(
                      context,
                      const LoginView(),
                    );
                  } else {
                    THelperFunctions.navigateToScreen(
                      context,
                      const ProfileView(),
                    );
                  }
                },
                trailing: isAuthenticated ? Iconsax.edit : Iconsax.login,
                leading: avatar,
              ),
            ),
            const SizedBox(height: AppSpacing.sectionGap),
          ],
        );
      },
    );
  }
}
