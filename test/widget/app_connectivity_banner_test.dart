import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:t_store/core/widgets/app_connectivity_banner.dart';

void main() {
  testWidgets('AppConnectivityBanner renders child properly', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AppConnectivityBanner(
          child: Scaffold(
            body: Text('Test Content'),
          ),
        ),
      ),
    );

    expect(find.text('Test Content'), findsOneWidget);
  });
}
