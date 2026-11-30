import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_theme.dart';
import 'package:t_store/core/widgets/app_card.dart';
import 'package:t_store/features/orders/domain/entities/order_entity.dart';
import 'package:t_store/features/shop/presentation/widgets/order_list_item.dart';
import 'package:t_store/l10n/app_localizations.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  String? copiedClipboardText;

  setUp(() {
    copiedClipboardText = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (MethodCall methodCall) async {
      if (methodCall.method == 'Clipboard.setData') {
        copiedClipboardText = (methodCall.arguments as Map)['text'] as String?;
        return null;
      }
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  final sampleOrder = OrderEntity(
    id: '6a607c54-1234-5678-90ab-cdef12345678',
    userId: 'user-1',
    status: OrderStatus.pending,
    subtotal: 129.99,
    total: 129.99,
    paymentMethod: 'cash',
    createdAt: DateTime(2026, 11, 14),
    items: const [
      OrderItemEntity(
        id: 'item-1',
        orderId: '6a607c54-1234-5678-90ab-cdef12345678',
        productId: 'prod-1',
        productName: 'Holographic Soccer Cleats',
        price: 129.99,
        quantity: 1,
      ),
    ],
  );

  Widget createWidgetUnderTest() {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('ar'),
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: OrderListItem(order: sampleOrder),
        ),
      ),
    );
  }

  testWidgets('OrderListItem renders copy order number icon and copies text on card', (tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Verify order number is displayed as '#6A607C54'
    expect(find.text('#6A607C54'), findsOneWidget);

    // Verify copy icon is present on the card
    final copyIcons = find.byIcon(Iconsax.copy);
    expect(copyIcons, findsOneWidget);

    // Tap the copy icon on the card
    await tester.tap(copyIcons.first);
    await tester.pump();

    // Verify clipboard content
    expect(copiedClipboardText, equals('#6A607C54'));

    // Verify snackbar is displayed with success message
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('تم نسخ رقم الطلب بنجاح'), findsOneWidget);
  });

  testWidgets('Tapping order opens sheet where order number header can be copied', (tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    // Tap AppCard to open modal bottom sheet
    await tester.tap(find.byType(AppCard));
    await tester.pumpAndSettle();

    // Now the bottom sheet is open, which contains header
    expect(find.text('رقم الطلب: #6A607C54'), findsOneWidget);

    // Tap header in bottom sheet to copy
    await tester.tap(find.text('رقم الطلب: #6A607C54'));
    await tester.pump();

    expect(copiedClipboardText, equals('#6A607C54'));

    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('تم نسخ رقم الطلب بنجاح'), findsOneWidget);
  });
}
