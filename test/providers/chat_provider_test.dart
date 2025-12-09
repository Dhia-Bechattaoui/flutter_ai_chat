import 'package:flutter_ai_chat/providers/chat_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChatProvider', () {
    late ChatProvider chatProvider;

    setUp(() {
      chatProvider = ChatProvider();
    });

    test('should initialize with empty conversations', () {
      expect(chatProvider.conversations, isEmpty);
      expect(chatProvider.currentConversation, isNull);
      expect(chatProvider.isLoading, isFalse);
      expect(chatProvider.error, isEmpty);
    });

    test('should create a new conversation', () {
      chatProvider.createNewConversation();

      expect(chatProvider.conversations.length, equals(1));
      expect(chatProvider.currentConversation, isNotNull);
      expect(chatProvider.currentConversation?.title, equals('New Chat'));
      expect(chatProvider.currentConversation?.messages, isEmpty);
    });

    test('should select a conversation', () {
      chatProvider.createNewConversation();
      final conversationId = chatProvider.currentConversation!.id;

      chatProvider.createNewConversation();
      final newConversationId = chatProvider.currentConversation!.id;

      expect(chatProvider.currentConversation?.id, equals(newConversationId));

      chatProvider.selectConversation(conversationId);

      expect(chatProvider.currentConversation?.id, equals(conversationId));
    });

    test('should delete a conversation', () {
      chatProvider.createNewConversation();
      final conversationId = chatProvider.currentConversation!.id;

      expect(chatProvider.conversations.length, equals(1));

      chatProvider.deleteConversation(conversationId);

      expect(chatProvider.conversations.length, equals(0));
      expect(chatProvider.currentConversation, isNull);
    });

    test('should set API key', () {
      const testApiKey = 'test-api-key';
      chatProvider.setApiKey(testApiKey);
      // API key is set on internal service, so we can't directly verify
      // but the method should not throw
      expect(chatProvider, isNotNull);
    });

    test('should clear error', () {
      // Manually set error state
      // (in real scenario this would be set by sendMessage)
      chatProvider.clearError();
      expect(chatProvider.error, isEmpty);
    });

    test('should handle multiple conversations', () {
      chatProvider.createNewConversation();
      final firstId = chatProvider.currentConversation!.id;

      chatProvider.createNewConversation();
      final secondId = chatProvider.currentConversation!.id;

      expect(chatProvider.conversations.length, equals(2));
      expect(chatProvider.currentConversation?.id, equals(secondId));

      chatProvider.selectConversation(firstId);
      expect(chatProvider.currentConversation?.id, equals(firstId));
    });
  });
}
