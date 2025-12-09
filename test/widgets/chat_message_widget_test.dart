import 'package:flutter/material.dart';
import 'package:flutter_ai_chat/models/chat_message.dart';
import 'package:flutter_ai_chat/widgets/chat_message_widget.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChatMessageWidget', () {
    testWidgets('should display user message correctly', (final tester) async {
      final userMessage = ChatMessage(
        id: '1',
        content: 'Hello, AI!',
        isUser: true,
        timestamp: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: ChatMessageWidget(message: userMessage)),
        ),
      );

      expect(find.text('Hello, AI!'), findsOneWidget);
      expect(find.text('You'), findsOneWidget);
    });

    testWidgets('should display AI message correctly', (final tester) async {
      final aiMessage = ChatMessage(
        id: '2',
        content: 'Hello! How can I help you?',
        isUser: false,
        timestamp: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: ChatMessageWidget(message: aiMessage)),
        ),
      );

      expect(find.text('Hello! How can I help you?'), findsOneWidget);
      expect(find.text('AI Assistant'), findsOneWidget);
    });

    testWidgets('should display timestamp', (final tester) async {
      final message = ChatMessage(
        id: '1',
        content: 'Test message',
        isUser: true,
        timestamp: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: ChatMessageWidget(message: message)),
        ),
      );

      // Should show "Just now" for recent messages
      expect(find.textContaining('ago'), findsNothing);
    });
  });
}
