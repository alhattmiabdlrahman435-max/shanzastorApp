import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/section_heading_view_model.dart';
import 'package:t_store/core/common/widgets/section_heading.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/personalization/presentation/view_models/settings_menu_tile_model.dart';
import 'package:t_store/features/personalization/presentation/widgets/legal_policy_sheets.dart';
import 'package:t_store/features/personalization/presentation/widgets/settings_menu_tile_list.dart';

/// Grouped Legal & Policies section in the Profile / Settings screen
/// adhering to Apple HIG grouped list specifications.
class LegalAndPoliciesSection extends StatelessWidget {
  const LegalAndPoliciesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final legalTiles = [
      SettingsMenuTileModel(
        onTap: () => LegalPolicySheets.showPrivacyPolicy(context),
        title: l10n.privacyPolicy,
        subtitle: l10n.privacyPolicySubtitle,
        leading: Iconsax.shield_tick,
      ),
      SettingsMenuTileModel(
        onTap: () => LegalPolicySheets.showTermsAndConditions(context),
        title: l10n.termsAndConditions,
        subtitle: l10n.termsAndConditionsSubtitle,
        leading: Iconsax.document_text,
      ),
      SettingsMenuTileModel(
        onTap: () => LegalPolicySheets.showAboutApp(context),
        title: l10n.aboutApp,
        subtitle: l10n.aboutAppSubtitle,
        leading: Iconsax.info_circle,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          sectionHeadingModel: SectionHeadingModel(
            title: l10n.policiesAndTerms,
            showActionButton: false,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SettingsMenuTileList(settingsMenuTiles: legalTiles),
      ],
    );
  }
}
