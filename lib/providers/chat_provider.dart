import 'package:flutter/foundation.dart';
import '../models/chat_message.dart';
import '../models/conversation.dart';
import '../services/ai_service.dart';

/// Manages the state of chat conversations and AI interactions.
///
/// This provider handles:
/// - Creating and managing conversations
/// - Sending messages to AI service
/// - Managing conversation selection and deletion
/// - Error handling and loading states
///
/// Example:
/// ```dart
/// final chatProvider = ChatProvider();
/// chatProvider.createNewConversation();
/// await chatProvider.sendMessage('Hello, AI!');
/// ```
class ChatProvider extends ChangeNotifier {
  /// Creates a new chat provider instance.
  ///
  /// Initializes with an empty conversation list and no current conversation.
  ChatProvider();

  /// Service for interacting with AI APIs.
  final AIService _aiService = AIService();

  /// List of all conversations.
  ///
  /// Conversations are stored in reverse chronological order (newest first).
  final List<Conversation> _conversations = [];

  /// The currently selected conversation.
  ///
  /// This is the conversation that will receive new messages.
  Conversation? _currentConversation;

  /// Whether an AI request is currently in progress.
  bool _isLoading = false;

  /// Current error message, if any.
  ///
  /// Empty string when there are no errors.
  String _error = '';

  /// List of all conversations.
  ///
  /// Returns a copy of the internal conversations list.
  List<Conversation> get conversations => _conversations;

  /// The currently selected conversation.
  ///
  /// Returns null if no conversation is selected.
  Conversation? get currentConversation => _currentConversation;

  /// Whether an AI request is currently in progress.
  bool get isLoading => _isLoading;

  /// Current error message, if any.
  ///
  /// Returns empty string when there are no errors.
  String get error => _error;

  /// Creates a new conversation and makes it the current one.
  ///
  /// The new conversation will have:
  /// - A unique ID based on current timestamp
  /// - Default title "New Chat"
  /// - Empty message list
  /// - Current timestamp as creation time
  void createNewConversation() {
    final conversation = Conversation(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'New Chat',
      messages: const [],
      createdAt: DateTime.now(),
    );
    _conversations.insert(0, conversation);
    _currentConversation = conversation;
    _error = '';
    notifyListeners();
  }

  /// Sends a message to the AI service and adds it to the current conversation.
  ///
  /// If no conversation is currently selected, a new one will be created.
  /// The method handles:
  /// - Adding the user message to the conversation
  /// - Setting loading state
  /// - Calling the AI service with streaming support
  /// - Adding the AI response in real-time as chunks arrive
  /// - Updating conversation title
  /// - Error handling
  ///
  /// Throws an exception if the AI service fails.
  Future<void> sendMessage(final String content) async {
    if (_currentConversation == null) {
      createNewConversation();
    }

    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      isUser: true,
      timestamp: DateTime.now(),
    );

    // Update conversation with user message
    _currentConversation = _currentConversation!.addMessage(userMessage);
    _updateConversationInList(_currentConversation!);

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      // Create AI message placeholder for streaming
      final aiMessageId = DateTime.now().millisecondsSinceEpoch.toString();
      var aiMessageContent = '';

      final aiMessage = ChatMessage(
        id: aiMessageId,
        content: aiMessageContent,
        isUser: false,
        timestamp: DateTime.now(),
      );

      // Add empty AI message first
      _currentConversation = _currentConversation!.addMessage(aiMessage);
      _updateConversationInList(_currentConversation!);

      // Stream the AI response
      final buffer = StringBuffer();
      await for (final chunk in _aiService.sendMessageStream(content)) {
        buffer.write(chunk);
        aiMessageContent = buffer.toString();

        // Update the AI message with accumulated content
        final updatedAiMessage = ChatMessage(
          id: aiMessageId,
          content: aiMessageContent,
          isUser: false,
          timestamp: DateTime.now(),
        );

        // Replace the last message (AI message) with updated content
        final messages = List<ChatMessage>.from(_currentConversation!.messages);
        messages[messages.length - 1] = updatedAiMessage;

        _currentConversation = _currentConversation!.copyWith(
          messages: messages,
          updatedAt: DateTime.now(),
        );
        _updateConversationInList(_currentConversation!);
        notifyListeners();
      }

      _updateConversationTitle();
    } on Exception catch (e) {
      _error = 'Failed to get AI response: $e';
      // Remove the empty AI message if there was an error
      if (_currentConversation != null &&
          _currentConversation!.messages.isNotEmpty &&
          !_currentConversation!.messages.last.isUser &&
          _currentConversation!.messages.last.content.isEmpty) {
        final messages = List<ChatMessage>.from(_currentConversation!.messages)
          ..removeLast();
        _currentConversation = _currentConversation!.copyWith(
          messages: messages,
        );
        _updateConversationInList(_currentConversation!);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Updates a conversation in the internal list.
  ///
  /// Replaces the existing conversation with the updated version.
  void _updateConversationInList(final Conversation updatedConversation) {
    final index = _conversations.indexWhere(
      (final c) => c.id == updatedConversation.id,
    );
    if (index != -1) {
      _conversations[index] = updatedConversation;
    }
  }

  /// Updates the conversation title based on the first user message.
  ///
  /// If the first user message is longer than 30 characters,
  /// it will be truncated with "..." appended.
  void _updateConversationTitle() {
    if (_currentConversation != null &&
        _currentConversation!.messages.isNotEmpty) {
      final firstUserMessage = _currentConversation!.messages.firstWhere(
        (final msg) => msg.isUser,
      );
      if (firstUserMessage.content.length > 30) {
        _currentConversation = _currentConversation!.updateTitle(
          '${firstUserMessage.content.substring(0, 30)}...',
        );
      } else {
        _currentConversation = _currentConversation!.updateTitle(
          firstUserMessage.content,
        );
      }
      _updateConversationInList(_currentConversation!);
    }
  }

  /// Selects a conversation by its ID.
  ///
  /// The [conversationId] should match an existing conversation.
  /// Clears any current error when a conversation is selected.
  void selectConversation(final String conversationId) {
    _currentConversation = _conversations.firstWhere(
      (final conv) => conv.id == conversationId,
    );
    _error = '';
    notifyListeners();
  }

  /// Deletes a conversation by its ID.
  ///
  /// If the deleted conversation was the current one, the first
  /// remaining conversation becomes current, or null if none remain.
  void deleteConversation(final String conversationId) {
    _conversations.removeWhere((final conv) => conv.id == conversationId);
    if (_currentConversation?.id == conversationId) {
      _currentConversation = _conversations.isNotEmpty
          ? _conversations.first
          : null;
    }
    notifyListeners();
  }

  /// Clears the current error message.
  ///
  /// Sets the error to an empty string and notifies listeners.
  void clearError() {
    _error = '';
    notifyListeners();
  }

  /// Sets the API key for the AI service.
  ///
  /// This method should be called before sending messages to ensure
  /// the AI service is properly configured.
  // ignore: avoid_setters_without_getters, use_setters_to_change_properties
  void setApiKey(final String apiKey) {
    _aiService.apiKey = apiKey;
  }
}
