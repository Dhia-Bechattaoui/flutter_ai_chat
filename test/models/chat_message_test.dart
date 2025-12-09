import 'package:flutter_ai_chat/models/chat_message.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChatMessage', () {
    test('should create a chat message with all required fields', () {
      final message = ChatMessage(
        id: '1',
        content: 'Hello, world!',
        isUser: true,
        timestamp: DateTime(2024),
      );

      expect(message.id, equals('1'));
      expect(message.content, equals('Hello, world!'));
      expect(message.isUser, isTrue);
      expect(message.timestamp, equals(DateTime(2024)));
    });

    test('should convert to and from JSON', () {
      final originalMessage = ChatMessage(
        id: '1',
        content: 'Hello, world!',
        isUser: true,
        timestamp: DateTime(2024, 1, 1, 12),
      );

      final json = originalMessage.toJson();
      final restoredMessage = ChatMessage.fromJson(json);

      expect(restoredMessage.id, equals(originalMessage.id));
      expect(restoredMessage.content, equals(originalMessage.content));
      expect(restoredMessage.isUser, equals(originalMessage.isUser));
      expect(restoredMessage.timestamp, equals(originalMessage.timestamp));
    });

    test('should create a copy with modified fields', () {
      final originalMessage = ChatMessage(
        id: '1',
        content: 'Hello',
        isUser: true,
        timestamp: DateTime(2024),
      );

      final modifiedMessage = originalMessage.copyWith(
        content: 'Hello, modified!',
        isUser: false,
      );

      expect(modifiedMessage.id, equals(originalMessage.id));
      expect(modifiedMessage.content, equals('Hello, modified!'));
      expect(modifiedMessage.isUser, isFalse);
      expect(modifiedMessage.timestamp, equals(originalMessage.timestamp));
    });

    test('should be equal when all fields match', () {
      final message1 = ChatMessage(
        id: '1',
        content: 'Hello',
        isUser: true,
        timestamp: DateTime(2024),
      );

      final message2 = ChatMessage(
        id: '1',
        content: 'Hello',
        isUser: true,
        timestamp: DateTime(2024),
      );

      expect(message1, equals(message2));
      expect(message1.hashCode, equals(message2.hashCode));
    });
  });
}
