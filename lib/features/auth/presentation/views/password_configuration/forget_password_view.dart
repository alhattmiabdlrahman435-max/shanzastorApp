import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/widgets/app_app_bar.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/features/auth/presentation/widgets/forget_password_form_section.dart';
import 'package:t_store/features/auth/presentation/widgets/forget_password_header_section.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const AppAppBar(showBackButton: true),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: AppSpacing.pagePadding(context),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ForgetPasswordHeaderSection(),
            SizedBox(height: AppSpacing.xxxl),
            ForgetPasswordFormSection(),
          ],
        ),
      ),
    );
  }
}
