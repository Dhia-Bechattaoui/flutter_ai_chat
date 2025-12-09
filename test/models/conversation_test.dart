import 'package:flutter_ai_chat/models/chat_message.dart';
import 'package:flutter_ai_chat/models/conversation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Conversation', () {
    test('should create a conversation with all required fields', () {
      final conversation = Conversation(
        id: 'conv1',
        title: 'Test Conversation',
        messages: const [],
        createdAt: DateTime(2024),
      );

      expect(conversation.id, equals('conv1'));
      expect(conversation.title, equals('Test Conversation'));
      expect(conversation.messages, isEmpty);
      expect(conversation.createdAt, equals(DateTime(2024)));
    });

    test('should add a message to conversation', () {
      final conversation = Conversation(
        id: 'conv1',
        title: 'Test',
        messages: const [],
        createdAt: DateTime(2024),
      );

      final message = ChatMessage(
        id: 'msg1',
        content: 'Hello',
        isUser: true,
        timestamp: DateTime(2024, 1, 1, 12),
      );

      final updatedConversation = conversation.addMessage(message);

      expect(updatedConversation.messages.length, equals(1));
      expect(updatedConversation.messages.first, equals(message));
      expect(updatedConversation.updatedAt, isNotNull);
    });

    test('should update conversation title', () {
      final conversation = Conversation(
        id: 'conv1',
        title: 'Old Title',
        messages: const [],
        createdAt: DateTime(2024),
      );

      final updatedConversation = conversation.updateTitle('New Title');

      expect(updatedConversation.title, equals('New Title'));
      expect(updatedConversation.updatedAt, isNotNull);
    });

    test('should return correct isEmpty and messageCount', () {
      final emptyConversation = Conversation(
        id: 'conv1',
        title: 'Test',
        messages: const [],
        createdAt: DateTime(2024),
      );

      expect(emptyConversation.isEmpty, isTrue);
      expect(emptyConversation.messageCount, equals(0));

      final message = ChatMessage(
        id: 'msg1',
        content: 'Hello',
        isUser: true,
        timestamp: DateTime(2024, 1, 1, 12),
      );

      final nonEmptyConversation = emptyConversation.addMessage(message);

      expect(nonEmptyConversation.isEmpty, isFalse);
      expect(nonEmptyConversation.messageCount, equals(1));
    });

    test('should return last message when available', () {
      final message1 = ChatMessage(
        id: 'msg1',
        content: 'First',
        isUser: true,
        timestamp: DateTime(2024, 1, 1, 12),
      );

      final message2 = ChatMessage(
        id: 'msg2',
        content: 'Second',
        isUser: false,
        timestamp: DateTime(2024, 1, 1, 12, 1),
      );

      final conversation = Conversation(
        id: 'conv1',
        title: 'Test',
        messages: [message1, message2],
        createdAt: DateTime(2024),
      );

      expect(conversation.lastMessage, equals(message2));
    });

    test('should convert to and from JSON', () {
      final message = ChatMessage(
        id: 'msg1',
        content: 'Hello',
        isUser: true,
        timestamp: DateTime(2024, 1, 1, 12),
      );

      final originalConversation = Conversation(
        id: 'conv1',
        title: 'Test',
        messages: [message],
        createdAt: DateTime(2024, 1, 1, 10),
        updatedAt: DateTime(2024, 1, 1, 12),
      );

      final json = originalConversation.toJson();
      final restoredConversation = Conversation.fromJson(json);

      expect(restoredConversation.id, equals(originalConversation.id));
      expect(restoredConversation.title, equals(originalConversation.title));
      expect(
        restoredConversation.messages.length,
        equals(originalConversation.messages.length),
      );
      expect(
        restoredConversation.createdAt,
        equals(originalConversation.createdAt),
      );
    });
  });
}
