import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/yemen_locations.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/utils/helpers/location_helper.dart';
import 'package:t_store/core/utils/validators/validation.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_text_field.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_cubit.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_state.dart';

class NewAddressForm extends StatefulWidget {
  const NewAddressForm({super.key});

  @override
  State<NewAddressForm> createState() => _NewAddressFormState();
}

class _NewAddressFormState extends State<NewAddressForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _streetController = TextEditingController();
  final _landmarkController = TextEditingController();
  final _countryController = TextEditingController(text: 'اليمن');

  String _selectedGovernorate = YemenLocations.governorates.first;
  String _selectedDistrict = YemenLocations.getDistricts(
    YemenLocations.governorates.first,
  ).first;
  bool _isDefault = true;
  bool _isLocating = false;
  double? _latitude;
  double? _longitude;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _streetController.dispose();
    _landmarkController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  void _onGovernorateChanged(String? newGov) {
    if (newGov == null) return;
    setState(() {
      _selectedGovernorate = newGov;
      final districts = YemenLocations.getDistricts(newGov);
      _selectedDistrict = districts.first;
    });
  }

  Future<void> _detectLocation() async {
    if (_isLocating) return;
    setState(() => _isLocating = true);

    try {
      final result = await LocationHelper.getCurrentLocationWithCoords(
        context,
      );
      final detected = result?.address;
      if (mounted && result != null) {
        _latitude = result.latitude;
        _longitude = result.longitude;
      }
      if (detected != null && detected.isNotEmpty && mounted) {
        // Try to match governorate from detected address
        for (final gov in YemenLocations.governorates) {
          if (detected.contains(gov)) {
            _onGovernorateChanged(gov);
            break;
          }
        }
        if (_streetController.text.trim().isEmpty) {
          _streetController.text = detected;
        }
      }
    } finally {
      if (mounted) {
        setState(() => _isLocating = false);
      }
    }
  }

  void _saveAddress() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    THelperFunctions.hideKeyboard();

    context.read<AddressesCubit>().addAddress(
      fullName: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      addressLine1: _streetController.text.trim(),
      addressLine2: _landmarkController.text.trim().isEmpty
          ? null
          : _landmarkController.text.trim(),
      city: _selectedGovernorate,
      state: _selectedDistrict,
      postalCode: null,
      country: _countryController.text.trim().isEmpty
          ? 'اليمن'
          : _countryController.text.trim(),
      isDefault: _isDefault,
      latitude: _latitude,
      longitude: _longitude,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final districts = YemenLocations.getDistricts(_selectedGovernorate);

    return BlocConsumer<AddressesCubit, AddressesState>(
      listener: (context, state) {
        if (state is AddressAdded) {
          THelperFunctions.showSnackBar(
            context: context,
            message: l10n.addressAddedSuccess,
            type: SnackBarType.success,
          );
          Navigator.of(context).pop(true);
        } else if (state is AddressesError) {
          THelperFunctions.showSnackBar(
            context: context,
            message: state.message,
            type: SnackBarType.error,
          );
        }
      },
      builder: (context, state) {
        final isSaving = state is AddressAdding;

        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // GPS Auto-detect Button
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  side: BorderSide(color: palette.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
                onPressed: _isLocating ? null : _detectLocation,
                icon: _isLocating
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator.adaptive(
                          strokeWidth: 2,
                        ),
                      )
                    : Icon(Iconsax.location, color: palette.primary),
                label: Text(
                  _isLocating ? l10n.loading : l10n.pinLocationOnMap,
                  style: TextStyle(
                    color: palette.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.formFieldGap),

              // Full Name
              AppTextField(
                controller: _nameController,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                prefixIcon: Iconsax.user,
                labelText: l10n.fullName,
                validator: (value) =>
                    TValidator.validateRequired(value, l10n: l10n),
              ),
              const SizedBox(height: AppSpacing.formFieldGap),

              // Phone Number
              AppTextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.telephoneNumber],
                textDirection: TextDirection.ltr,
                prefixIcon: Iconsax.mobile,
                labelText: l10n.phoneNo,
                hintText: '77XXXXXXX',
                validator: (value) =>
                    TValidator.validatePhoneNumber(value, l10n: l10n),
              ),
              const SizedBox(height: AppSpacing.formFieldGap),

              // Governorate & District Dropdowns
              DropdownButtonFormField<String>(
                isExpanded: true,
                initialValue: _selectedGovernorate,
                decoration: InputDecoration(
                  labelText: l10n.governorate,
                  prefixIcon: const Icon(Iconsax.map_1),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                ),
                items: YemenLocations.governorates
                    .map(
                      (gov) => DropdownMenuItem(
                        value: gov,
                        child: Text(gov, overflow: TextOverflow.ellipsis),
                      ),
                    )
                    .toList(),
                onChanged: _onGovernorateChanged,
              ),
              const SizedBox(height: AppSpacing.formFieldGap),
              DropdownButtonFormField<String>(
                isExpanded: true,
                key: ValueKey(_selectedGovernorate),
                initialValue: districts.contains(_selectedDistrict)
                    ? _selectedDistrict
                    : districts.first,
                decoration: InputDecoration(
                  labelText: l10n.district,
                  prefixIcon: const Icon(Iconsax.buildings),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                ),
                items: districts
                    .map(
                      (dist) => DropdownMenuItem(
                        value: dist,
                        child: Text(
                          dist,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() => _selectedDistrict = val);
                  }
                },
              ),
              const SizedBox(height: AppSpacing.formFieldGap),

              // Street / Neighborhood
              AppTextField(
                controller: _streetController,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.streetAddressLine1],
                prefixIcon: Iconsax.building_31,
                labelText: l10n.street,
                hintText: 'مثال: شارع حدة - حي الرويشان',
                validator: (value) =>
                    TValidator.validateRequired(value, l10n: l10n),
              ),
              const SizedBox(height: AppSpacing.formFieldGap),

              // Nearest Landmark
              AppTextField(
                controller: _landmarkController,
                textInputAction: TextInputAction.next,
                prefixIcon: Iconsax.flag,
                labelText: l10n.nearestLandmark,
                hintText: l10n.nearestLandmarkHint,
              ),
              const SizedBox(height: AppSpacing.formFieldGap),

              // Country (Defaults to Yemen)
              AppTextField(
                controller: _countryController,
                textInputAction: TextInputAction.done,
                prefixIcon: Iconsax.global,
                labelText: l10n.country,
                readOnly: true,
              ),
              const SizedBox(height: AppSpacing.sm),

              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _isDefault,
                onChanged: (value) => setState(() => _isDefault = value),
                title: Text(l10n.setAsDefaultAddress),
              ),
              const SizedBox(height: AppSpacing.xxl),

              AppButton.primary(
                label: l10n.save,
                isLoading: isSaving,
                loadingLabel: l10n.loading,
                onPressed: _saveAddress,
              ),
            ],
          ),
        );
      },
    );
  }
}
