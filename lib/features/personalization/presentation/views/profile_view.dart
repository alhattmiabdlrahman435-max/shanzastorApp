import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_confirmation_dialog.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/core/widgets/app_text_field.dart';
import 'package:t_store/features/auth/domain/entities/user_entity.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/personalization/presentation/cubit/profile_cubit.dart';
import 'package:t_store/features/personalization/presentation/cubit/profile_state.dart';
import 'package:t_store/features/personalization/presentation/view_models/profile_entity_tile_model.dart';
import 'package:t_store/features/personalization/presentation/widgets/personal_information_section.dart';
import 'package:t_store/features/personalization/presentation/widgets/profile_information_section.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  Future<void> _showEditFieldDialog({
    required BuildContext context,
    required String title,
    required String initialValue,
    required ValueChanged<String> onSave,
    TextInputType? keyboardType,
    TextDirection? textDirection,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _EditFieldDialog(
        title: title,
        initialValue: initialValue,
        onSave: onSave,
        keyboardType: keyboardType,
        textDirection: textDirection,
      ),
    );
  }

  Future<void> _confirmDeleteAccount(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await AppConfirmationDialog.show(
      context: context,
      title: l10n.deleteAccount,
      message: '${l10n.deleteAccountConfirm}\n\n${l10n.deleteAccountWarning}',
      confirmLabel: l10n.deleteAccount,
      isDestructive: true,
      icon: Iconsax.trash,
    );
    if (confirmed && context.mounted) {
      try {
        await context.read<AuthCubit>().signOut();
        if (context.mounted) {
          THelperFunctions.showSnackBar(
            context: context,
            message: 'تم حذف حسابك بنجاح وتسجيل الخروج',
            type: SnackBarType.success,
          );
          Navigator.of(context).popUntil((route) => route.isFirst);
        }
      } catch (e) {
        if (context.mounted) {
          THelperFunctions.showSnackBar(
            context: context,
            message: 'حدث خطأ أثناء معالجة الطلب: $e',
            type: SnackBarType.error,
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AppScaffold(
      dismissKeyboardOnTap: false,
      appBar: CustomAppBar(
        appBarModel: AppBarModel(
          title: Text(l10n.profileTitle),
          hasArrowBack: true,
        ),
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, authState) {
          if (authState is! AuthAuthenticated) {
            return EmptyStateWidget.guest(
              context: context,
              subtitle: l10n.guestProfilePrompt,
              icon: Iconsax.user,
            );
          }

          return BlocProvider<ProfileCubit>(
            create: (_) => sl<ProfileCubit>()..getProfile(),
            child: BlocConsumer<ProfileCubit, ProfileState>(
              listener: (context, state) {
                if (state is ProfileUpdated) {
                  THelperFunctions.showSnackBar(
                    context: context,
                    message: l10n.profileUpdatedSuccess,
                    type: SnackBarType.success,
                  );
                  context.read<ProfileCubit>().getProfile();
                } else if (state is ProfileError) {
                  THelperFunctions.showSnackBar(
                    context: context,
                    message: state.message,
                    type: SnackBarType.error,
                  );
                }
              },
              builder: (context, state) {
                if (state is ProfileLoading) {
                  return const AppLoadingState();
                }

                final UserEntity user = state is ProfileLoaded
                    ? state.user
                    : (state is ProfileUpdated ? state.user : authState.user);

                final displayName =
                    (user.fullName != null && user.fullName!.trim().isNotEmpty)
                    ? user.fullName!.trim()
                    : l10n.notProvided;
                final displayPhone =
                    (user.phone != null && user.phone!.trim().isNotEmpty)
                    ? user.phone!.trim()
                    : l10n.notProvided;
                final shortUserId = user.id.length > 8
                    ? user.id.substring(0, 8).toUpperCase()
                    : user.id;

                final profileInformation = [
                  ProfileEntityTileModel(
                    title: l10n.fullName,
                    value: displayName,
                    onTap: () => _showEditFieldDialog(
                      context: context,
                      title: l10n.editName,
                      initialValue: user.fullName ?? '',
                      onSave: (val) => context
                          .read<ProfileCubit>()
                          .updateProfile(fullName: val),
                    ),
                  ),
                  ProfileEntityTileModel(
                    title: l10n.username,
                    value: user.email.split('@').first,
                  ),
                ];

                final personalInformation = [
                  ProfileEntityTileModel(
                    trailing: Iconsax.copy,
                    title: l10n.userId,
                    value: shortUserId,
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: user.id));
                      THelperFunctions.showSnackBar(
                        context: context,
                        message: l10n.copiedToClipboard,
                        type: SnackBarType.success,
                      );
                    },
                  ),
                  ProfileEntityTileModel(title: l10n.email, value: user.email),
                  ProfileEntityTileModel(
                    title: l10n.phoneNo,
                    value: displayPhone,
                    onTap: () => _showEditFieldDialog(
                      context: context,
                      title: l10n.editPhone,
                      initialValue: user.phone ?? '',
                      keyboardType: TextInputType.phone,
                      textDirection: TextDirection.ltr,
                      onSave: (val) => context
                          .read<ProfileCubit>()
                          .updateProfile(phone: val),
                    ),
                  ),
                  if (user.createdAt != null)
                    ProfileEntityTileModel(
                      title: l10n.shippingDateLabel,
                      value: TFormatter.formatShortDate(
                        user.createdAt,
                        locale: context.localeCode,
                      ),
                    ),
                ];

                return RefreshIndicator(
                  onRefresh: () => context.read<ProfileCubit>().getProfile(),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: AppSpacing.pagePadding(context),
                    child: Column(
                      children: [
                        ProfileInformationSection(
                          profileInformation: profileInformation,
                          avatarUrl: user.avatarUrl,
                          onChangePicture: () {
                            THelperFunctions.showSnackBar(
                              context: context,
                              message: l10n.comingSoonMessage,
                              type: SnackBarType.info,
                            );
                          },
                        ),
                        const SizedBox(height: AppSpacing.sectionGap),
                        PersonalInformationSection(
                          personalInformation: personalInformation,
                        ),
                        const SizedBox(height: AppSpacing.sectionGap),
                        AppButton.danger(
                          label: l10n.deleteAccount,
                          onPressed: () => _confirmDeleteAccount(context),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class SpaceBetweenSectionsWithDivider extends StatelessWidget {
  const SpaceBetweenSectionsWithDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Divider(),
    );
  }
}

class _EditFieldDialog extends StatefulWidget {
  const _EditFieldDialog({
    required this.title,
    required this.initialValue,
    required this.onSave,
    this.keyboardType,
    this.textDirection,
  });

  final String title;
  final String initialValue;
  final ValueChanged<String> onSave;
  final TextInputType? keyboardType;
  final TextDirection? textDirection;

  @override
  State<_EditFieldDialog> createState() => _EditFieldDialogState();
}

class _EditFieldDialogState extends State<_EditFieldDialog> {
  late final TextEditingController _controller;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      title: Text(widget.title),
      content: Form(
        key: _formKey,
        child: AppTextField(
          controller: _controller,
          autofocus: true,
          keyboardType: widget.keyboardType,
          textDirection: widget.textDirection,
          textInputAction: TextInputAction.done,
          validator: (val) =>
              (val == null || val.trim().isEmpty) ? l10n.fieldRequired : null,
        ),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: AppButton.secondary(
                label: l10n.cancel,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: AppButton.primary(
                label: l10n.save,
                onPressed: () {
                  if (!(_formKey.currentState?.validate() ?? false)) return;
                  final value = _controller.text.trim();
                  Navigator.of(context).pop();
                  widget.onSave(value);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
