import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/chat_provider.dart';
import '../widgets/chat_input_widget.dart';
import '../widgets/chat_message_widget.dart';
import '../widgets/sidebar_widget.dart';

/// The main chat screen that displays conversations and messages.
///
/// This screen provides the primary interface for:
/// - Viewing chat messages
/// - Sending new messages
/// - Managing conversations via sidebar
/// - Responsive layout for different screen sizes
///
/// The screen automatically adapts to show a sidebar on larger screens
/// and a drawer on smaller screens.
class ChatScreen extends StatefulWidget {
  /// Creates a new chat screen.
  ///
  /// The [key] parameter is passed to the superclass constructor.
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

/// State class for the ChatScreen.
///
/// Manages the scroll controller and provides methods for building
/// different parts of the chat interface.
class _ChatScreenState extends State<ChatScreen> {
  /// Controller for scrolling the chat messages.
  ///
  /// Used to automatically scroll to the bottom when new messages arrive.
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Scrolls the chat to the bottom to show the latest messages.
  ///
  /// This method animates the scroll position to the maximum extent
  /// with a smooth animation curve.
  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      unawaited(
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        ),
      );
    }
  }

  @override
  Widget build(final BuildContext context) => Scaffold(
    body: Consumer<ChatProvider>(
      builder: (final context, final chatProvider, final child) => Row(
        children: [
          // Sidebar
          if (MediaQuery.of(context).size.width > 600)
            SizedBox(
              width: 300,
              child: SidebarWidget(
                conversations: chatProvider.conversations,
                currentConversation: chatProvider.currentConversation,
                onConversationSelected: chatProvider.selectConversation,
                onNewConversation: chatProvider.createNewConversation,
                onConversationDeleted: chatProvider.deleteConversation,
              ),
            ),

          // Main chat area
          Expanded(
            child: Column(
              children: [
                // App bar
                AppBar(
                  title: Text(
                    chatProvider.currentConversation?.title ?? 'New Chat',
                    style: const TextStyle(fontSize: 18),
                  ),
                  actions: [
                    if (MediaQuery.of(context).size.width <= 600)
                      IconButton(
                        icon: const Icon(Icons.menu),
                        onPressed: () {
                          Scaffold.of(context).openDrawer();
                        },
                      ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: chatProvider.createNewConversation,
                    ),
                  ],
                ),

                // Chat messages
                Expanded(
                  child: chatProvider.currentConversation == null
                      ? _buildWelcomeScreen()
                      : _buildChatMessages(chatProvider),
                ),

                // Chat input
                if (chatProvider.currentConversation != null)
                  ChatInputWidget(
                    onMessageSent: (final message) {
                      unawaited(chatProvider.sendMessage(message));
                      _scrollToBottom();
                    },
                    isLoading: chatProvider.isLoading,
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
    drawer: MediaQuery.of(context).size.width <= 600
        ? Drawer(
            child: Consumer<ChatProvider>(
              builder: (final context, final chatProvider, final child) =>
                  SidebarWidget(
                    conversations: chatProvider.conversations,
                    currentConversation: chatProvider.currentConversation,
                    onConversationSelected: (final conversationId) {
                      chatProvider.selectConversation(conversationId);
                      Navigator.pop(context);
                    },
                    onNewConversation: chatProvider.createNewConversation,
                    onConversationDeleted: chatProvider.deleteConversation,
                  ),
            ),
          )
        : null,
  );

  /// Builds the welcome screen shown when no conversation is selected.
  ///
  /// Displays:
  /// - Welcome icon and title
  /// - Description text
  /// - Button to start a new chat
  Widget _buildWelcomeScreen() => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.chat_bubble_outline,
          size: 80,
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.6),
        ),
        const SizedBox(height: 24),
        Text(
          'Welcome to Flutter AI Chat',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Start a new conversation to begin chatting with AI',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.7),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        ElevatedButton.icon(
          onPressed: () {
            context.read<ChatProvider>().createNewConversation();
          },
          icon: const Icon(Icons.add),
          label: const Text('Start New Chat'),
        ),
      ],
    ),
  );

  /// Builds the chat messages list for the current conversation.
  ///
  /// Displays all messages in the conversation with proper spacing
  /// and scroll behavior. Shows a helpful message if no messages exist.
  ///
  /// The [chatProvider] contains the current conversation state.
  Widget _buildChatMessages(final ChatProvider chatProvider) {
    final messages = chatProvider.currentConversation!.messages;

    if (messages.isEmpty) {
      return const Center(
        child: Text('No messages yet. Start the conversation!'),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: messages.length,
      itemBuilder: (final context, final index) {
        final message = messages[index];
        return ChatMessageWidget(
          message: message,
          isLast: index == messages.length - 1,
        );
      },
    );
  }
}
