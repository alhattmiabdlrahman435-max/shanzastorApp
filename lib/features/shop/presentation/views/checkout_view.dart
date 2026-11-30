import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/view_models/success_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/empty_state_widget.dart';
import 'package:t_store/core/common/widgets/navigation_menu.dart';
import 'package:t_store/core/common/widgets/success_view.dart';
import 'package:t_store/core/cubits/navigation_menu_cubit/navigation_menu_cubit.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';
import 'package:t_store/core/utils/formatters/formatter.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/core/widgets/app_text_field.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/cart/domain/entities/cart_item_entity.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_state.dart';
import 'package:t_store/features/orders/domain/repositories/order_repository.dart';
import 'package:t_store/features/orders/presentation/cubit/orders_cubit.dart';
import 'package:t_store/features/orders/presentation/cubit/orders_state.dart';
import 'package:t_store/features/personalization/domain/entities/address_entity.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_cubit.dart';
import 'package:t_store/features/personalization/presentation/cubit/addresses_state.dart';
import 'package:t_store/features/personalization/presentation/views/add_new_addresses_view.dart';
import 'package:t_store/features/shop/domain/entities/coupon_validation_entity.dart';
import 'package:t_store/features/shop/domain/entities/payment_account_entity.dart';
import 'package:t_store/features/shop/domain/entities/shipping_zone_entity.dart';
import 'package:t_store/features/shop/domain/repositories/storefront_config_repository.dart';
import 'package:t_store/features/shop/presentation/controller/shop_cubit.dart';
import 'package:t_store/features/shop/presentation/widgets/billing_address_section.dart';
import 'package:t_store/features/shop/presentation/widgets/billing_amount_sction.dart';
import 'package:t_store/features/shop/presentation/widgets/billing_payment_section.dart';
import 'package:t_store/features/shop/presentation/widgets/cart_items_list.dart';
import 'package:t_store/features/shop/presentation/widgets/coupon_code.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String _paymentMethod = 'cash';
  String? _couponCode;
  CouponValidationEntity? _validatedCoupon;
  AddressEntity? _selectedAddress;
  List<PaymentAccountEntity> _paymentAccounts = const [];
  List<ShippingZoneEntity> _shippingZones = const [];
  final TextEditingController _referenceController = TextEditingController();
  XFile? _receiptImage;
  bool _isPreparingReceipt = false;

  Future<void> _pickReceiptImage() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1600,
      );
      if (picked != null) {
        setState(() => _receiptImage = picked);
      }
    } catch (e) {
      if (mounted) {
        THelperFunctions.showSnackBar(
          context: context,
          message: 'تعذر اختيار الصورة: $e',
          type: SnackBarType.error,
        );
      }
    }
  }

  late final AddressesCubit _addressesCubit;
  late final OrdersCubit _ordersCubit;

  @override
  void initState() {
    super.initState();
    _addressesCubit = sl<AddressesCubit>()..getAddresses();
    _ordersCubit = sl<OrdersCubit>();
    _loadCheckoutConfig();
  }

  Future<void> _loadCheckoutConfig() async {
    if (!sl.isRegistered<StorefrontConfigRepository>()) return;
    final repo = sl<StorefrontConfigRepository>();
    final results = await Future.wait([
      repo.getActivePaymentAccounts(),
      repo.getActiveShippingZones(),
    ]);
    if (!mounted) return;
    setState(() {
      results[0].fold((_) {}, (acc) {
        _paymentAccounts = acc as List<PaymentAccountEntity>;
      });
      results[1].fold((_) {}, (zones) {
        _shippingZones = zones as List<ShippingZoneEntity>;
      });
    });
  }

  ShippingZoneEntity? _resolveShippingZone(AddressEntity? address) {
    if (address == null || _shippingZones.isEmpty) return null;
    for (final zone in _shippingZones) {
      if (zone.governorate == address.city &&
          zone.district != null &&
          zone.district == address.state) {
        return zone;
      }
    }
    for (final zone in _shippingZones) {
      if (zone.governorate == address.city &&
          (zone.district == null || zone.district!.isEmpty)) {
        return zone;
      }
    }
    for (final zone in _shippingZones) {
      if (zone.governorate == address.city) {
        return zone;
      }
    }
    return null;
  }

  double _shippingFeeForSubtotal(double subtotal) {
    final zone = _resolveShippingZone(_selectedAddress);
    if (zone == null) return 0;
    return zone.effectiveFeeForSubtotal(subtotal);
  }

  double _discountAmount() => _validatedCoupon?.discountAmount ?? 0;

  PaymentAccountEntity? _selectedAccount() {
    for (final acc in _paymentAccounts) {
      if (acc.methodCode == _paymentMethod) return acc;
    }
    return null;
  }

  @override
  void dispose() {
    _referenceController.dispose();
    _addressesCubit.close();
    _ordersCubit.close();
    super.dispose();
  }

  static void _navigateToHome(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<NavigationMenuCubit>()),
            if (sl.isRegistered<ShopCubit>())
              BlocProvider(create: (_) => sl<ShopCubit>()),
          ],
          child: const NavigationMenu(),
        ),
      ),
      (route) => false,
    );
  }

  Future<void> _openAddAddress(BuildContext context) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const AddNewAddressesView()),
    );
    if (mounted) {
      await _addressesCubit.getAddresses();
    }
  }

  Future<void> _submitOrder(
    BuildContext context,
    List<CartItemEntity> items,
    double subtotal,
  ) async {
    final l10n = context.l10n;
    if (items.isEmpty) {
      THelperFunctions.showSnackBar(
        context: context,
        message: l10n.cartEmpty,
        type: SnackBarType.warning,
      );
      return;
    }

    final address = _selectedAddress;
    if (address == null) {
      THelperFunctions.showSnackBar(
        context: context,
        message: l10n.addAddressToCheckout,
        type: SnackBarType.warning,
      );
      return;
    }

    final ref = _referenceController.text.trim();
    final requiresReceipt =
        _selectedAccount()?.requiresReceipt ?? (_paymentMethod != 'cash');
    if (_paymentMethod != 'cash' &&
        requiresReceipt &&
        ref.isEmpty &&
        _receiptImage == null) {
      THelperFunctions.showSnackBar(
        context: context,
        message: 'يرجى إدخال رقم الحوالة/المرجع أو إرفاق صورة الإشعار',
        type: SnackBarType.warning,
      );
      return;
    }

    List<int>? receiptBytes;
    if (_receiptImage != null) {
      setState(() => _isPreparingReceipt = true);
      try {
        receiptBytes = await _receiptImage!.readAsBytes();
      } catch (e) {
        if (mounted) {
          setState(() => _isPreparingReceipt = false);
          THelperFunctions.showSnackBar(
            context: context,
            message: 'تعذر قراءة صورة الإشعار: $e',
            type: SnackBarType.error,
          );
        }
        return;
      }
      if (mounted) {
        setState(() => _isPreparingReceipt = false);
      }
    }

    final orderItems = items.map((cartItem) {
      final product = cartItem.product;
      final imageUrl = product != null
          ? (product.images.isNotEmpty
                ? product.images.first
                : product.thumbnail)
          : null;
      return CreateOrderItemParams(
        productId: cartItem.productId,
        variationId: cartItem.variationId,
        productName: product?.name ?? '',
        productImage: imageUrl,
        price: cartItem.unitPrice,
        quantity: cartItem.quantity,
        selectedAttributes: cartItem.selectedAttributes,
      );
    }).toList();

    final zone = _resolveShippingZone(address);
    final shippingCost = _shippingFeeForSubtotal(subtotal);
    final discount = _discountAmount();

    _ordersCubit.createOrder(
      addressId: address.id,
      items: orderItems,
      paymentMethod: _paymentMethod,
      couponCode: _couponCode,
      shippingCost: shippingCost,
      discount: discount,
      shippingZoneId: zone?.id,
      paymentReference: ref.isNotEmpty ? ref : null,
      receiptFileName: _receiptImage?.name,
      receiptFileBytes: receiptBytes,
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _addressesCubit),
        BlocProvider.value(value: _ordersCubit),
      ],
      child: BlocConsumer<OrdersCubit, OrdersState>(
        listener: (context, state) async {
          if (state is OrderCreated) {
            await context.read<CartCubit>().clearCart();
            if (!context.mounted) return;
            THelperFunctions.navigateReplacementToScreen(
              context,
              SuccessView(
                successModel: SuccessModel(
                  onButtonPressed: _navigateToHome,
                  image: TImages.successfulPaymentIcon,
                  buttonText: l10n.done,
                  subTitle: l10n.paymentSuccessfulSubtitle,
                  title: l10n.paymentSuccessful,
                ),
              ),
            );
          } else if (state is OrdersError) {
            THelperFunctions.showSnackBar(
              context: context,
              message: state.message,
              type: SnackBarType.error,
            );
          }
        },
        builder: (context, orderState) {
          return BlocConsumer<AddressesCubit, AddressesState>(
            listener: (context, addrState) {
              if (addrState is AddressesLoaded) {
                setState(() {
                  _selectedAddress =
                      addrState.defaultAddress ??
                      (addrState.addresses.isNotEmpty
                          ? addrState.addresses.first
                          : null);
                });
              }
            },
            builder: (context, addrState) {
              final addresses = addrState is AddressesLoaded
                  ? addrState.addresses
                  : <AddressEntity>[];

              return AppScaffold(
                appBar: CustomAppBar(
                  appBarModel: AppBarModel(
                    hasArrowBack: true,
                    title: Text(
                      l10n.orderReview,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
                bottomNavigationBar: BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, authState) {
                    if (authState is! AuthAuthenticated) {
                      return const SizedBox.shrink();
                    }
                    return BlocBuilder<CartCubit, CartState>(
                      builder: (context, cartState) {
                        final items = cartState is CartLoaded
                            ? cartState.items
                            : <CartItemEntity>[];
                        final subtotal = cartState is CartLoaded
                            ? cartState.totalPrice
                            : 0.0;
                        if (items.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        final shippingFee = _shippingFeeForSubtotal(subtotal);
                        final discount = _discountAmount();
                        final grandTotal = (subtotal + shippingFee - discount)
                            .clamp(0.0, double.infinity);
                        final formattedTotal = TFormatter.formatCurrency(
                          grandTotal,
                          locale: context.localeCode,
                          symbol: l10n.currencySymbol,
                        );
                        final isCreating =
                            orderState is OrderCreating || _isPreparingReceipt;

                        return Container(
                          decoration: BoxDecoration(
                            color: palette.surface,
                            border: Border(
                              top: BorderSide(color: palette.border),
                            ),
                          ),
                          child: SafeArea(
                            top: false,
                            child: Padding(
                              padding: AppSpacing.pagePadding(context),
                              child: AppButton.primary(
                                label: l10n.checkoutWithAmount(formattedTotal),
                                isLoading: isCreating,
                                loadingLabel: l10n.loading,
                                onPressed: () =>
                                    _submitOrder(context, items, subtotal),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
                body: BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, authState) {
                    if (authState is AuthGuest ||
                        authState is AuthUnauthenticated) {
                      return EmptyStateWidget.guest(
                        context: context,
                        subtitle: l10n.guestCartPrompt,
                        icon: Iconsax.shopping_bag,
                      );
                    }

                    return BlocBuilder<CartCubit, CartState>(
                      builder: (context, cartState) {
                        final items = cartState is CartLoaded
                            ? cartState.items
                            : <CartItemEntity>[];
                        final subtotal = cartState is CartLoaded
                            ? cartState.totalPrice
                            : 0.0;

                        if (cartState is CartLoading) {
                          return const AppLoadingState();
                        }

                        if (items.isEmpty) {
                          return EmptyStateWidget(
                            icon: Iconsax.shopping_cart,
                            title: l10n.cartEmpty,
                            subtitle: l10n.cartEmptySubtitle,
                          );
                        }

                        return SingleChildScrollView(
                          padding: AppSpacing.pagePadding(context),
                          child: Column(
                            children: [
                              CartItemsList(
                                items: items,
                                showAddRemoveButtons: false,
                                shrinkWrap: true,
                              ),
                              const SizedBox(height: AppSpacing.sectionGap),
                              CouponCode(
                                subtotal: subtotal,
                                onApply: (code) {
                                  setState(
                                    () => _couponCode =
                                        code.isEmpty ? null : code,
                                  );
                                },
                                onCouponValidated: (validation) {
                                  setState(() {
                                    _validatedCoupon = validation;
                                    _couponCode = validation?.valid == true
                                        ? validation?.code
                                        : null;
                                  });
                                },
                              ),
                              const SizedBox(height: AppSpacing.sectionGap),
                              AppCard(
                                child: Column(
                                  children: [
                                    BillingAmountSection(
                                      subtotal: subtotal,
                                      shippingFee:
                                          _shippingFeeForSubtotal(subtotal),
                                      discount: _discountAmount(),
                                    ),
                                    const Divider(
                                      height: AppSpacing.sectionGap,
                                    ),
                                    BillingPaymentSection(
                                      selectedMethod: _paymentMethod,
                                      paymentAccounts: _paymentAccounts,
                                      onMethodChanged: (method) {
                                        setState(() => _paymentMethod = method);
                                      },
                                    ),
                                    if (_paymentMethod != 'cash') ...[
                                      const SizedBox(height: AppSpacing.md),
                                      AppTextField(
                                        controller: _referenceController,
                                        labelText: l10n.paymentReference,
                                        hintText: l10n.paymentReferenceHint,
                                        prefixIcon: Iconsax.receipt_2,
                                      ),
                                      const SizedBox(height: AppSpacing.sm),
                                      if (_receiptImage == null)
                                        InkWell(
                                          onTap: _pickReceiptImage,
                                          borderRadius: BorderRadius.circular(12),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 12,
                                              horizontal: 14,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(
                                                color: palette.primary.withValues(alpha: 0.5),
                                              ),
                                              color: palette.primarySoft.withValues(alpha: 0.3),
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Iconsax.document_upload,
                                                  size: 18,
                                                  color: palette.primary,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  'إرفاق صورة إشعار الحوالة (اختياري)',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                        color: palette.primary,
                                                        fontWeight: FontWeight.w600,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      else
                                        Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(12),
                                            border: Border.all(
                                              color: palette.success.withValues(alpha: 0.5),
                                            ),
                                            color: palette.success.withValues(alpha: 0.08),
                                          ),
                                          child: Row(
                                            children: [
                                              ClipRRect(
                                                borderRadius: BorderRadius.circular(8),
                                                child: Image.file(
                                                  File(_receiptImage!.path),
                                                  width: 44,
                                                  height: 44,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'تم إرفاق إشعار التحويل',
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodyMedium
                                                          ?.copyWith(
                                                            fontWeight: FontWeight.w700,
                                                            color: palette.success,
                                                          ),
                                                    ),
                                                    Text(
                                                      _receiptImage!.name,
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: Theme.of(context).textTheme.bodySmall,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              IconButton(
                                                icon: Icon(
                                                  Iconsax.trash,
                                                  color: palette.error,
                                                  size: 18,
                                                ),
                                                onPressed: () {
                                                  setState(() => _receiptImage = null);
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                    const Divider(
                                      height: AppSpacing.sectionGap,
                                    ),
                                    BillingAddressSection(
                                      selectedAddress: _selectedAddress,
                                      addresses: addresses,
                                      onAddressSelected: (address) {
                                        setState(
                                          () => _selectedAddress = address,
                                        );
                                      },
                                      onAddAddress: () =>
                                          _openAddAddress(context),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
