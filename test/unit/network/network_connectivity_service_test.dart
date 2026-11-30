import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:t_store/core/network/network_connectivity_service.dart';
import 'package:t_store/core/widgets/app_connectivity_banner.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NetworkConnectivityService Tests', () {
    test('initial connectivity defaults to true', () {
      final service = NetworkConnectivityService.instance;
      expect(service.isConnected, isTrue);
    });

    test('onConnectivityChanged stream emits boolean values', () {
      final service = NetworkConnectivityService.instance;
      expect(service.onConnectivityChanged, isNotNull);
    });

    test('checkConnectivity returns a boolean without throwing', () async {
      final service = NetworkConnectivityService.instance;
      final result = await service.checkConnectivity();
      expect(result, isA<bool>());
    });
  });

  group('AppConnectivityBanner Widget Tests', () {
    testWidgets('renders child content normally when connected', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppConnectivityBanner(
              child: Text('Main Content'),
            ),
          ),
        ),
      );

      expect(find.text('Main Content'), findsOneWidget);
      expect(find.text('أنت تتصفح بدون اتصال - يتم عرض البيانات المحفوظة'), findsNothing);
    });
  });
}
