import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:t_store/core/theme/app_theme.dart';
import 'package:t_store/features/chat/domain/entities/chat_message_entity.dart';
import 'package:t_store/features/chat/presentation/widgets/chat_empty_state.dart';
import 'package:t_store/features/chat/presentation/widgets/chat_input_bar.dart';
import 'package:t_store/features/chat/presentation/widgets/chat_message_bubble.dart';
import 'package:t_store/l10n/app_localizations.dart';

Widget createLocalizedTestWidget(Widget child, {Locale locale = const Locale('ar')}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: const [
      Locale('ar'),
      Locale('en'),
    ],
    theme: AppTheme.lightTheme,
    home: Scaffold(body: child),
  );
}

void main() {
  group('ChatMessageBubble Tests', () {
    final testTime = DateTime(2024, 1, 15, 14, 30);

    testWidgets('renders outgoing message (isMe: true) with message content', (tester) async {
      final outgoingMessage = ChatMessageEntity(
        id: 'msg-1',
        senderId: 'user-me',
        receiverId: 'support-1',
        content: 'مرحباً، أود السؤال عن موعد وصول الطلب',
        messageType: MessageType.text,
        isRead: true,
        createdAt: testTime,
      );

      await tester.pumpWidget(
        createLocalizedTestWidget(
          ChatMessageBubble(
            message: outgoingMessage,
            isMe: true,
          ),
        ),
      );

      expect(find.text('مرحباً، أود السؤال عن موعد وصول الطلب'), findsOneWidget);
      expect(find.byIcon(Icons.done_all_rounded), findsOneWidget);
    });

    testWidgets('renders incoming message (isMe: false) with sender name and avatar', (tester) async {
      final incomingMessage = ChatMessageEntity(
        id: 'msg-2',
        senderId: 'support-1',
        receiverId: 'user-me',
        content: 'أهلاً بك! سيصل طلبك خلال 24 ساعة.',
        messageType: MessageType.text,
        isRead: false,
        createdAt: testTime,
        senderName: 'خدمة عملاء شأنزا',
      );

      await tester.pumpWidget(
        createLocalizedTestWidget(
          ChatMessageBubble(
            message: incomingMessage,
            isMe: false,
            showAvatar: true,
          ),
        ),
      );

      expect(find.text('أهلاً بك! سيصل طلبك خلال 24 ساعة.'), findsOneWidget);
      expect(find.text('خدمة عملاء شأنزا'), findsOneWidget);
    });

    testWidgets('renders system message centered with special styling', (tester) async {
      final systemMessage = ChatMessageEntity(
        id: 'sys-1',
        senderId: 'system',
        receiverId: 'user-me',
        content: 'تم بدء المحادثة مع ممثل الدعم',
        messageType: MessageType.system,
        createdAt: testTime,
      );

      await tester.pumpWidget(
        createLocalizedTestWidget(
          ChatMessageBubble(
            message: systemMessage,
            isMe: false,
          ),
        ),
      );

      expect(find.text('تم بدء المحادثة مع ممثل الدعم'), findsOneWidget);
    });
  });

  group('ChatInputBar Tests', () {
    testWidgets('types text and triggers onSend on send button tap', (tester) async {
      String? sentMessage;

      await tester.pumpWidget(
        createLocalizedTestWidget(
          ChatInputBar(
            onSend: (text) => sentMessage = text,
          ),
        ),
      );

      final textField = find.byType(TextField);
      expect(textField, findsOneWidget);

      await tester.enterText(textField, 'أين يقع فرع صنعاء؟');
      await tester.pump();

      final sendButton = find.byIcon(Icons.send_rounded);
      expect(sendButton, findsOneWidget);

      await tester.tap(sendButton);
      await tester.pump();

      expect(sentMessage, equals('أين يقع فرع صنعاء؟'));
      expect(find.text('أين يقع فرع صنعاء؟'), findsNothing);
    });

    testWidgets('shows progress indicator when isSending is true', (tester) async {
      await tester.pumpWidget(
        createLocalizedTestWidget(
          ChatInputBar(
            onSend: (_) {},
            isSending: true,
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byIcon(Icons.send_rounded), findsNothing);
    });
  });

  group('ChatEmptyState Tests', () {
    testWidgets('renders welcome title, online status, and handles chip tap', (tester) async {
      String? selectedSuggestion;

      await tester.pumpWidget(
        createLocalizedTestWidget(
          ChatEmptyState(
            onSuggestionSelected: (s) => selectedSuggestion = s,
          ),
        ),
      );

      expect(find.text('تواصل مع خدمة العملاء'), findsOneWidget);
      expect(find.text('متاح الآن'), findsOneWidget);

      // Tap on a suggestion chip
      final chipFinder = find.text('📦 استفسار عن حالة طلب');
      expect(chipFinder, findsOneWidget);

      await tester.tap(chipFinder);
      await tester.pump();

      expect(selectedSuggestion, equals('📦 استفسار عن حالة طلب'));
    });
  });
}
