import 'package:flutter_test/flutter_test.dart';
import 'package:t_store/core/widgets/app_cached_image.dart';

void main() {
  group('NFR-PERF-01: Image Sanitization & High-Speed CDN Mapping', () {
    test('sanitizes blocked i.imgur.com URLs to fast Unsplash CDN', () {
      const blockedHeadphonesUrl = 'https://i.imgur.com/yVeIeDa.jpeg';
      final sanitized = AppCachedImage.sanitizeImageUrl(blockedHeadphonesUrl);

      expect(sanitized, isNot(contains('i.imgur.com')));
      expect(sanitized, contains('images.unsplash.com'));
    });

    test('sanitizes laptop imgur URL accurately', () {
      const blockedLaptopUrl = 'https://i.imgur.com/ItHcq7o.jpeg';
      final sanitized = AppCachedImage.sanitizeImageUrl(blockedLaptopUrl);

      expect(sanitized, isNot(contains('i.imgur.com')));
      expect(sanitized, contains('images.unsplash.com'));
    });

    test('preserves valid external URLs unchanged', () {
      const validUrl = 'https://images.unsplash.com/photo-custom?w=500';
      final sanitized = AppCachedImage.sanitizeImageUrl(validUrl);

      expect(sanitized, equals(validUrl));
    });

    test('preserves local assets and relative paths unchanged', () {
      const assetPath = 'assets/icons/brands/nike.png';
      final sanitized = AppCachedImage.sanitizeImageUrl(assetPath);

      expect(sanitized, equals(assetPath));
    });
  });
}
