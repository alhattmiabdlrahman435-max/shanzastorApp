import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/features/shop/presentation/views/orders_view.dart';
import 'package:t_store/features/shop/presentation/views/product_details_view.dart';

/// Deep Link Service supporting:
/// - Custom schemes: `tstore://product/{id}`, `tstore://order/{id}`, `tstore://product?id={id}`
/// - App Links & Universal Links: `https://shanza.app/product/{id}` or `https://tstore.app/product/{id}`
class DeepLinkService {
  DeepLinkService._();
  static final DeepLinkService instance = DeepLinkService._();

  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  void initialize() {
    _initDeepLinks();
  }

  Future<void> _initDeepLinks() async {
    // 1. Cold start launch link
    try {
      final initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        _handleUri(initialUri);
      }
    } catch (_) {}

    // 2. Stream links while running / resumed
    _linkSubscription = _appLinks.uriLinkStream.listen(
      (uri) => _handleUri(uri),
      onError: (_) {},
    );
  }

  void _handleUri(Uri uri) {
    final segments = uri.pathSegments;
    if (segments.contains('order') || uri.host == 'order') {
      _navigateToOrders();
      return;
    }

    final productId = _extractProductId(uri);
    if (productId != null && productId.isNotEmpty) {
      _navigateToProduct(productId);
    }
  }

  /// Handles notification/banner `action_type` + `action_id` payloads consistently with Dashboard.
  void handleNotificationAction(String? actionType, String? actionId) {
    if (actionType == null || actionType.isEmpty) return;
    switch (actionType.toLowerCase()) {
      case 'product':
        if (actionId != null && actionId.isNotEmpty) {
          _navigateToProduct(actionId);
        }
        break;
      case 'order':
        _navigateToOrders();
        break;
      default:
        break;
    }
  }

  String? _extractProductId(Uri uri) {
    // Check path segments: e.g. /product/123
    if (uri.pathSegments.isNotEmpty) {
      final segments = uri.pathSegments;
      final productIndex = segments.indexOf('product');
      if (productIndex != -1 && productIndex + 1 < segments.length) {
        return segments[productIndex + 1];
      }
      if (uri.host == 'product' && segments.isNotEmpty) {
        return segments.first;
      }
    }

    // Check query parameters: ?id=123 or ?productId=123
    if (uri.queryParameters.containsKey('id')) {
      return uri.queryParameters['id'];
    }
    if (uri.queryParameters.containsKey('productId')) {
      return uri.queryParameters['productId'];
    }

    return null;
  }

  void _navigateToProduct(String productId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = THelperFunctions.navigatorKey.currentContext;
      if (context != null) {
        THelperFunctions.navigateToScreen(
          context,
          ProductDetailsView(productId: productId),
        );
      }
    });
  }

  void _navigateToOrders() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = THelperFunctions.navigatorKey.currentContext;
      if (context != null) {
        THelperFunctions.navigateToScreen(context, const OrdersView());
      }
    });
  }

  void dispose() {
    _linkSubscription?.cancel();
  }
}
