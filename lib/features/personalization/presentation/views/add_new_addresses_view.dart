import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_cubit.dart';
import 'package:t_store/features/personalization/presentation/widgets/new_address_form.dart';

class AddNewAddressesView extends StatelessWidget {
  const AddNewAddressesView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocProvider<AddressesCubit>(
      create: (_) => sl<AddressesCubit>(),
      child: AppScaffold(
        appBar: CustomAppBar(
          appBarModel: AppBarModel(
            title: Text(l10n.addNewAddressTitle),
            hasArrowBack: true,
          ),
        ),
        body: SingleChildScrollView(
          padding: AppSpacing.pagePadding(context),
          child: const NewAddressForm(),
        ),
      ),
    );
  }
}
