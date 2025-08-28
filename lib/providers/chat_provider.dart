import 'package:flutter/foundation.dart';
import 'package:flutter_ai_chat/models/chat_message.dart';
import 'package:flutter_ai_chat/models/conversation.dart';
import 'package:flutter_ai_chat/services/ai_service.dart';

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
  /// - Calling the AI service
  /// - Adding the AI response
  /// - Updating conversation title
  /// - Error handling
  ///
  /// Throws an exception if the AI service fails.
  Future<void> sendMessage(String content) async {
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
      final aiResponse = await _aiService.sendMessage(content);
      final aiMessage = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: aiResponse,
        isUser: false,
        timestamp: DateTime.now(),
      );

      // Update conversation with AI message
      _currentConversation = _currentConversation!.addMessage(aiMessage);
      _updateConversationInList(_currentConversation!);

      _updateConversationTitle();
    } on Exception catch (e) {
      _error = 'Failed to get AI response: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Updates a conversation in the internal list.
  ///
  /// Replaces the existing conversation with the updated version.
  void _updateConversationInList(Conversation updatedConversation) {
    final index =
        _conversations.indexWhere((c) => c.id == updatedConversation.id);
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
      final firstUserMessage =
          _currentConversation!.messages.firstWhere((msg) => msg.isUser);
      if (firstUserMessage.content.length > 30) {
        _currentConversation = _currentConversation!
            .updateTitle('${firstUserMessage.content.substring(0, 30)}...');
      } else {
        _currentConversation =
            _currentConversation!.updateTitle(firstUserMessage.content);
      }
      _updateConversationInList(_currentConversation!);
    }
  }

  /// Selects a conversation by its ID.
  ///
  /// The [conversationId] should match an existing conversation.
  /// Clears any current error when a conversation is selected.
  void selectConversation(String conversationId) {
    _currentConversation =
        _conversations.firstWhere((conv) => conv.id == conversationId);
    _error = '';
    notifyListeners();
  }

  /// Deletes a conversation by its ID.
  ///
  /// If the deleted conversation was the current one, the first
  /// remaining conversation becomes current, or null if none remain.
  void deleteConversation(String conversationId) {
    _conversations.removeWhere((conv) => conv.id == conversationId);
    if (_currentConversation?.id == conversationId) {
      _currentConversation =
          _conversations.isNotEmpty ? _conversations.first : null;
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
}
