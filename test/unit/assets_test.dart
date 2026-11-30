import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:t_store/core/utils/constants/image_strings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Asset loading verification', () {
    test('all product fallback images load successfully from rootBundle', () async {
      for (final path in TImages.productsImages) {
        final data = await rootBundle.load(path);
        expect(data.lengthInBytes, greaterThan(0), reason: 'Failed to load $path');
      }
    });

    test('all brand icons load successfully from rootBundle', () async {
      for (final path in TImages.brandIcons) {
        final data = await rootBundle.load(path);
        expect(data.lengthInBytes, greaterThan(0), reason: 'Failed to load $path');
      }
    });
  });
}
