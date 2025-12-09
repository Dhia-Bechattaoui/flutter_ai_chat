import 'package:flutter/material.dart';
import 'package:flutter_ai_chat/widgets/chat_input_widget.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChatInputWidget', () {
    testWidgets('should display input field', (final tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: ChatInputWidget(onMessageSent: (_) {})),
        ),
      );

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Type your message...'), findsOneWidget);
    });

    testWidgets('should call onMessageSent when message is sent', (
      final tester,
    ) async {
      String? sentMessage;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ChatInputWidget(
              onMessageSent: (final message) {
                sentMessage = message;
              },
            ),
          ),
        ),
      );

      final textField = find.byType(TextField);
      await tester.enterText(textField, 'Hello, AI!');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(sentMessage, equals('Hello, AI!'));
    });

    testWidgets('should disable input when loading', (final tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ChatInputWidget(onMessageSent: (_) {}, isLoading: true),
          ),
        ),
      );

      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.enabled, isFalse);
      expect(find.text('AI is thinking...'), findsOneWidget);
    });

    testWidgets('should not send empty messages', (final tester) async {
      var wasCalled = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ChatInputWidget(
              onMessageSent: (_) {
                wasCalled = true;
              },
            ),
          ),
        ),
      );

      final sendButton = find.byIcon(Icons.send);
      await tester.tap(sendButton);
      await tester.pump();

      expect(wasCalled, isFalse);
    });
  });
}
