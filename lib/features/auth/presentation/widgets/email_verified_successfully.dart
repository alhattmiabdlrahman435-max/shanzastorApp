import 'package:flutter/material.dart';
import 'package:t_store/core/common/view_models/success_view_model.dart';
import 'package:t_store/core/common/widgets/success_view.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';

class EmailVerifiedSuccessfully extends StatelessWidget {
  const EmailVerifiedSuccessfully({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SuccessView(
      successModel: SuccessModel(
        image: TImages.staticSuccessIllustration,
        title: l10n.yourAccountCreatedTitle,
        subTitle: l10n.yourAccountCreatedSubTitle,
        buttonText: l10n.continueText,
        onButtonPressed: (ctx) {
          THelperFunctions.navigateReplacementToScreen(
            ctx,
            const LoginView(),
          );
        },
      ),
    );
  }
}
