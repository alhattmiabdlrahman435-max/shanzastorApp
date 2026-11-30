import 'dart:convert';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:t_store/core/theme/app_colors.dart';

/// A unified, highly performant and fail-safe image rendering component.
/// Supports network URLs, local device files, assets, and base64 data URLs with memory caching.
class AppCachedImage extends StatelessWidget {
  const AppCachedImage({
    super.key,
    required this.imageUrl,
    this.fallbackAsset,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.errorIcon = Icons.image_not_supported_rounded,
    this.backgroundColor,
  });

  final String? imageUrl;
  final String? fallbackAsset;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final IconData errorIcon;
  final Color? backgroundColor;

  /// Sanitizes network URLs by mapping known blocked hosts (e.g. i.imgur.com)
  /// to fast, reliable global CDNs to prevent DNS timeout hangs.
  static String sanitizeImageUrl(String url) {
    if (url.contains('i.imgur.com')) {
      // Headphones & Audio
      if (url.contains('yVeIeDa') ||
          url.contains('SolkFEB') ||
          url.contains('YaSqa06') ||
          url.contains('jByJ4ih') ||
          url.contains('KXj6Tpb') ||
          url.contains('KIGW49u') ||
          url.contains('mWwek7p') ||
          url.contains('isQAliJ') ||
          url.contains('5B8UQfh')) {
        return 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&q=80';
      }
      // Mouse & Peripherals
      if (url.contains('w3Y8NwQ') ||
          url.contains('WJFOGIC') ||
          url.contains('dV4Nklf')) {
        return 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=600&q=80';
      }
      // Laptop & Computers
      if (url.contains('ItHcq7o') ||
          url.contains('55GM3XZ') ||
          url.contains('tcNJxoW') ||
          url.contains('OKn1KFI') ||
          url.contains('G4f21Ai') ||
          url.contains('Z9oKRVJ')) {
        return 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=600&q=80';
      }
      // Phone Cases & Mobile
      if (url.contains('yb9UQKL') ||
          url.contains('bNiORct') ||
          url.contains('m2owtQG')) {
        return 'https://images.unsplash.com/photo-1580910051074-3eb694886505?w=600&q=80';
      }
      // Kitchen & Appliances
      if (url.contains('keVCVIa') ||
          url.contains('afHY7v2') ||
          url.contains('yAOihUe')) {
        return 'https://images.unsplash.com/photo-1585515320310-259814833e62?w=600&q=80';
      }
      // Clothes & T-Shirts & Hoodies
      if (url.contains('axsyGpD') ||
          url.contains('T8oq9X2') ||
          url.contains('J6MinJn') ||
          url.contains('QkIa5tT')) {
        return 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&q=80';
      }
      if (url.contains('9DqEOV5') ||
          url.contains('ae0AEYn') ||
          url.contains('mZ4rUjj')) {
        return 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=600&q=80';
      }
      if (url.contains('cHddUCu') ||
          url.contains('CFOjAgK') ||
          url.contains('wbIMMme') ||
          url.contains('R2PN9Wq') ||
          url.contains('IvxMPFr') ||
          url.contains('7eW9nXP')) {
        return 'https://images.unsplash.com/photo-1556905055-8f358a7a47b2?w=600&q=80';
      }
      if (url.contains('cBuLvBi') ||
          url.contains('N1GkCIR') ||
          url.contains('kKc9A5p')) {
        return 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?w=600&q=80';
      }
      // Shoes & Footwear
      if (url.contains('qNOjJje') ||
          url.contains('NjfCFnu') ||
          url.contains('eYtvXS1') ||
          url.contains('hKcMNJs') ||
          url.contains('NYToymX') ||
          url.contains('HiiapCt')) {
        return 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80';
      }
      if (url.contains('mcW42Gi') ||
          url.contains('mhn7qsF') ||
          url.contains('F8vhnFJ')) {
        return 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&q=80';
      }
      if (url.contains('Au8J9sX') ||
          url.contains('gdr8BW2') ||
          url.contains('KDCZxnJ') ||
          url.contains('9qrmE1b') ||
          url.contains('wqKxBVH') ||
          url.contains('sWSV6DK')) {
        return 'https://images.unsplash.com/photo-1533867617858-e7b97e060509?w=600&q=80';
      }
      if (url.contains('62gGzeF') ||
          url.contains('5MoPuFM') ||
          url.contains('sUVj7pK') ||
          url.contains('AzAY4Ed') ||
          url.contains('umfnS9P') ||
          url.contains('uFyuvLg')) {
        return 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=600&q=80';
      }
      // Furniture
      if (url.contains('3dU0m72') || url.contains('zPU3EVa')) {
        return 'https://images.unsplash.com/photo-1580481077195-c26880292867?w=600&q=80';
      }
      if (url.contains('NWIJKUj') ||
          url.contains('Jn1YSLk') ||
          url.contains('VNZRvx5') ||
          url.contains('DMQHGA0') ||
          url.contains('qrs9QBg') ||
          url.contains('XVp8T1I')) {
        return 'https://images.unsplash.com/photo-1615066390971-03e4e1c36ddf?w=600&q=80';
      }
      if (url.contains('Qphac99') ||
          url.contains('dJjpEgG') ||
          url.contains('MxJyADq')) {
        return 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=600&q=80';
      }
      // Accessories & Luggage & Bicycles
      if (url.contains('jVfoZnP') ||
          url.contains('Tnl15XK') ||
          url.contains('7OqTPO6')) {
        return 'https://images.unsplash.com/photo-1565026057447-bc90a3dceb87?w=600&q=80';
      }
      if (url.contains('Lqaqz59') ||
          url.contains('uSqWK0m') ||
          url.contains('atWACf1')) {
        return 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&q=80';
      }
      if (url.contains('BG8J0Fj') ||
          url.contains('ujHBpCX') ||
          url.contains('WHeVL9H')) {
        return 'https://images.unsplash.com/photo-1485965120184-e220f721d03e?w=600&q=80';
      }
      if (url.contains('TF0pXdL') ||
          url.contains('BLDByXP') ||
          url.contains('b7trwCv')) {
        return 'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=600&q=80';
      }
      if (url.contains('Ex5x3IU') ||
          url.contains('z7wAQwe') ||
          url.contains('kc0Dj9S')) {
        return 'https://images.unsplash.com/photo-1558981403-c5f9899a28bc?w=600&q=80';
      }
      return 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&q=80';
    }
    return url;
  }

  @override
  Widget build(BuildContext context) {
    final rawUrl = imageUrl?.trim();

    if (rawUrl == null || rawUrl.isEmpty) {
      return _wrapBorderRadius(_buildFallbackWidget(context));
    }

    // 1. Asset path
    if (rawUrl.startsWith('assets/')) {
      final cw = (width != null && width!.isFinite && width! > 0)
          ? (width! * 2).round().clamp(64, 1200)
          : 600;
      final ch = (height != null && height!.isFinite && height! > 0)
          ? (height! * 2).round().clamp(64, 1200)
          : 600;
      return _wrapBorderRadius(
        Image.asset(
          rawUrl,
          width: width,
          height: height,
          cacheWidth: cw,
          cacheHeight: ch,
          fit: fit,
          errorBuilder: (context, error, stackTrace) =>
              _buildFallbackWidget(context),
        ),
      );
    }

    // 2. Base64 Data URL or raw base64
    if (rawUrl.startsWith('data:image') ||
        (rawUrl.length > 200 &&
            !rawUrl.startsWith('http') &&
            !rawUrl.startsWith('/'))) {
      try {
        final commaIndex = rawUrl.indexOf(',');
        final base64String =
            commaIndex != -1 ? rawUrl.substring(commaIndex + 1) : rawUrl;
        final bytes = base64Decode(
          base64String.replaceAll('\n', '').replaceAll('\r', ''),
        );
        return _wrapBorderRadius(
          Image.memory(
            bytes,
            width: width,
            height: height,
            fit: fit,
            errorBuilder: (context, error, stackTrace) =>
                _buildFallbackWidget(context),
          ),
        );
      } catch (_) {
        // Continue to fallback
      }
    }

    // 3. Local File path
    if (rawUrl.startsWith('/') || rawUrl.startsWith('file://')) {
      final cleanPath = rawUrl.startsWith('file://')
          ? rawUrl.replaceFirst('file://', '')
          : rawUrl;
      final file = File(cleanPath);
      if (file.existsSync()) {
        return _wrapBorderRadius(
          Image.file(
            file,
            width: width,
            height: height,
            fit: fit,
            errorBuilder: (context, error, stackTrace) =>
                _buildFallbackWidget(context),
          ),
        );
      }
    }

    // 4. Network URL with DNS sanitization & memory capping
    final cleanNetworkUrl = sanitizeImageUrl(rawUrl);

    final imageWidget = CachedNetworkImage(
      imageUrl: cleanNetworkUrl,
      width: width,
      height: height,
      fit: fit,
      memCacheWidth: 600,
      memCacheHeight: 600,
      maxWidthDiskCache: 1000,
      maxHeightDiskCache: 1000,
      fadeInDuration: const Duration(milliseconds: 180),
      fadeOutDuration: const Duration(milliseconds: 100),
      placeholder: (context, u) => _buildShimmerPlaceholder(context),
      errorWidget: (context, u, error) {
        if (fallbackAsset != null && fallbackAsset!.isNotEmpty) {
          final cw = (width != null && width!.isFinite && width! > 0)
              ? (width! * 2).round().clamp(64, 1200)
              : 600;
          final ch = (height != null && height!.isFinite && height! > 0)
              ? (height! * 2).round().clamp(64, 1200)
              : 600;
          return Image.asset(
            fallbackAsset!,
            width: width,
            height: height,
            cacheWidth: cw,
            cacheHeight: ch,
            fit: fit,
            errorBuilder: (c, e, s) => _buildFallbackWidget(context),
          );
        }
        return _buildFallbackWidget(context);
      },
    );

    return _wrapBorderRadius(imageWidget);
  }

  Widget _wrapBorderRadius(Widget child) {
    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: child);
    }
    return child;
  }

  Widget _buildFallbackWidget(BuildContext context) {
    if (fallbackAsset != null && fallbackAsset!.isNotEmpty) {
      final cw = (width != null && width!.isFinite && width! > 0)
          ? (width! * 2).round().clamp(64, 1200)
          : 600;
      final ch = (height != null && height!.isFinite && height! > 0)
          ? (height! * 2).round().clamp(64, 1200)
          : 600;
      return Image.asset(
        fallbackAsset!,
        width: width,
        height: height,
        cacheWidth: cw,
        cacheHeight: ch,
        fit: fit,
        errorBuilder: (context, error, stackTrace) =>
            _buildIconFallback(context),
      );
    }
    return _buildIconFallback(context);
  }

  Widget _buildIconFallback(BuildContext context) {
    final palette = context.palette;
    return Container(
      width: width,
      height: height,
      color: backgroundColor ?? palette.surfaceSecondary,
      child: Center(
        child: Icon(
          errorIcon,
          size: (height != null && height! < 50) ? 20 : 28,
          color: palette.textTertiary,
        ),
      ),
    );
  }

  Widget _buildShimmerPlaceholder(BuildContext context) {
    final palette = context.palette;
    final baseColor = palette.isDark
        ? palette.surfaceMuted
        : const Color(0xFFE5E7EB);
    final highlightColor = palette.isDark
        ? palette.border
        : const Color(0xFFF3F4F6);

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Container(
        width: width,
        height: height,
        color: baseColor,
      ),
    );
  }
}
