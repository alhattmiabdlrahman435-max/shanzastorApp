import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/common/view_models/app_bar_view_model.dart';
import 'package:t_store/core/common/widgets/app_bar.dart';
import 'package:t_store/core/common/widgets/product_shimmer.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/enums/status.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/widgets/app_scaffold.dart';
import 'package:t_store/core/widgets/app_state_views.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/domain/usecases/get_product_by_id_usecase.dart';
import 'package:t_store/features/shop/presentation/views/checkout_view.dart';
import 'package:t_store/features/shop/presentation/widgets/bottom_add_to_cart.dart';
import 'package:t_store/features/shop/presentation/widgets/checkout_button.dart';
import 'package:t_store/features/shop/presentation/widgets/product_attributes.dart';
import 'package:t_store/features/shop/presentation/widgets/product_description_section.dart';
import 'package:t_store/features/shop/presentation/widgets/product_image_slider.dart';
import 'package:t_store/features/shop/presentation/widgets/product_metadata.dart';
import 'package:t_store/features/shop/presentation/widgets/whatsapp_express_card.dart';

/// Ultra-modern luxury product details view conforming strictly to Apple HIG
/// and the high-end Otella/Booking design system.
class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key, this.product, this.productId});

  final ProductEntity? product;
  final String? productId;

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  ProductEntity? _product;
  bool _isLoadingProduct = false;
  String? _errorMessage;
  int _quantity = 1;
  bool _isSubmitting = false;
  final Map<String, dynamic> _selectedAttributes = {};
  int _selectedGalleryImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _product = widget.product;
    if (_product == null && widget.productId != null) {
      _loadProductById(widget.productId!);
    } else {
      _initAttributes();
    }
  }

  Future<void> _loadProductById(String id) async {
    setState(() {
      _isLoadingProduct = true;
      _errorMessage = null;
    });

    try {
      final getProductById = sl<GetProductByIdUsecase>();
      final result = await getProductById(id);
      if (!mounted) return;
      result.fold(
        (failure) {
          setState(() {
            _errorMessage = failure;
            _isLoadingProduct = false;
          });
        },
        (product) {
          setState(() {
            _product = product;
            _isLoadingProduct = false;
          });
          _initAttributes();
        },
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _isLoadingProduct = false;
      });
    }
  }

  void _initAttributes() {
    final attributes = _product?.attributes;
    if (attributes != null) {
      for (final entry in attributes.entries) {
        if (entry.value is List && (entry.value as List).isNotEmpty) {
          _selectedAttributes[entry.key] = (entry.value as List).first;
        } else if (entry.value != null) {
          _selectedAttributes[entry.key] = entry.value;
        }
      }
    }
  }

  bool _isGuest(BuildContext context) {
    try {
      final authState = context.read<AuthCubit>().state;
      return authState is AuthGuest || authState is AuthUnauthenticated;
    } catch (_) {
      return false;
    }
  }

  String? get _selectedVariationId {
    final product = _product;
    if (product == null || product.variations.isEmpty) return null;
    for (final v in product.variations) {
      if (!v.isActive) continue;
      bool matches = true;
      for (final entry in _selectedAttributes.entries) {
        final vVal = v.attributes[entry.key];
        if (vVal != null && vVal.toString() != entry.value.toString()) {
          matches = false;
          break;
        }
      }
      if (matches) return v.id;
    }
    return null;
  }

  Future<void> _addToCart({bool goToCheckout = false}) async {
    if (_isSubmitting) return;
    final l10n = context.l10n;
    final product = _product;
    if (product == null) return;
    if (!product.isInStock) {
      THelperFunctions.showSnackBar(
        context: context,
        message: l10n.outOfStock,
        type: SnackBarType.warning,
      );
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      await context.read<CartCubit>().addToCart(
        productId: product.id,
        variationId: _selectedVariationId,
        quantity: _quantity,
        selectedAttributes: _selectedAttributes.isEmpty
            ? null
            : _selectedAttributes,
      );
      if (!mounted) return;
      if (goToCheckout) {
        if (_isGuest(context)) {
          THelperFunctions.showSnackBar(
            context: context,
            message: 'يرجى تسجيل الدخول لمتابعة إتمام الطلب',
            type: SnackBarType.warning,
          );
          THelperFunctions.navigateToScreen(context, const LoginView());
        } else {
          THelperFunctions.navigateToScreen(context, const CheckoutView());
        }
      } else {
        THelperFunctions.showSnackBar(
          context: context,
          message: l10n.addedToCart,
          type: SnackBarType.success,
        );
      }
    } catch (_) {
      // Errors are surfaced via CartCubit state.
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (_isLoadingProduct) {
      return AppScaffold(
        appBar: CustomAppBar(
          appBarModel: AppBarModel(
            hasArrowBack: true,
            title: Text(l10n.productDetails),
          ),
        ),
        body: const Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: ProductShimmer(),
        ),
      );
    }

    if (_errorMessage != null || _product == null) {
      return AppScaffold(
        appBar: CustomAppBar(
          appBarModel: AppBarModel(
            hasArrowBack: true,
            title: Text(l10n.productDetails),
          ),
        ),
        body: AppErrorState(
          message: _errorMessage ?? l10n.noProductsFound,
          onRetry: () {
            if (widget.productId != null) {
              _loadProductById(widget.productId!);
            }
          },
        ),
      );
    }

    final product = _product!;
    final inStock = product.isInStock;
    final maxStock = product.stock;
    final horizontal = AppSpacing.horizontalFor(context);

    return AppScaffold(
      safeAreaTop: false,
      dismissKeyboardOnTap: false,
      bottomNavigationBar: BottomAddToCart(
        quantity: _quantity,
        inStock: inStock,
        isLoading: _isSubmitting,
        onDecrement: () {
          if (_quantity > 1) {
            setState(() => _quantity--);
          }
        },
        onIncrement: () {
          if (_quantity < maxStock) {
            setState(() => _quantity++);
          }
        },
        onAddToCart: () => _addToCart(goToCheckout: false),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // 1. Hero Gallery with Frosted Glass Controls
            ProductImageSlider(
              product: product,
              selectedImageIndex: _selectedGalleryImageIndex,
              onImageChanged: (index) {
                _selectedGalleryImageIndex = index;
              },
            ),

            // 2. Main Product Content
            Padding(
              padding: EdgeInsets.fromLTRB(
                horizontal,
                AppSpacing.lg,
                horizontal,
                AppSpacing.sectionGap,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Header, Pricing Card & Trust Badges
                  ProductMetadata(product: product),

                  // Color & Size Variations
                  ProductAttributes(
                    product: product,
                    selectedAttributes: _selectedAttributes,
                    onAttributeSelected: (key, value) {
                      setState(() {
                        _selectedAttributes[key] = value;
                        // Map selected color to corresponding image in gallery
                        final lowerKey = key.toLowerCase().trim();
                        final isColor = lowerKey == 'color' ||
                            lowerKey == 'colors' ||
                            lowerKey == 'اللون' ||
                            lowerKey == 'الوان';
                        if (isColor && product.attributes != null) {
                          final colorList = product.attributes![key];
                          if (colorList is List && colorList.isNotEmpty) {
                            final idx = colorList.indexOf(value);
                            if (idx >= 0 && idx < product.images.length) {
                              _selectedGalleryImageIndex = idx;
                            }
                          }
                        }
                      });
                    },
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Instant Buy Button (Primary Action)
                  CheckoutButton(
                    isEnabled: inStock,
                    isLoading: _isSubmitting,
                    onPressed: () => _addToCart(goToCheckout: true),
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // WhatsApp Express Order Card
                  WhatsAppExpressCard(
                    product: product,
                    quantity: _quantity,
                    selectedAttributes: _selectedAttributes,
                  ),

                  const SizedBox(height: AppSpacing.sectionGap),

                  // Description & Reviews Section
                  ProductDescriptionAndReviewsSection(product: product),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
