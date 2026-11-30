import 'package:flutter/material.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/features/auth/presentation/widgets/login_form_section.dart';
import 'package:t_store/features/auth/presentation/widgets/login_header_section.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontal = AppSpacing.horizontalFor(context);

    return AppScaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: AppSpacing.xxl,
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [LoginHeaderSection(), LoginFormSection()],
        ),
      ),
    );
  }
}
