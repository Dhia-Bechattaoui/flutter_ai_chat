import 'package:flutter/material.dart';
import 'package:flutter_ai_chat/providers/chat_provider.dart';
import 'package:flutter_ai_chat/widgets/chat_input_widget.dart';
import 'package:flutter_ai_chat/widgets/chat_message_widget.dart';
import 'package:flutter_ai_chat/widgets/sidebar_widget.dart';
import 'package:provider/provider.dart';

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
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Consumer<ChatProvider>(
          builder: (context, chatProvider, child) => Row(
            children: [
              // Sidebar
              if (MediaQuery.of(context).size.width > 600)
                SizedBox(
                  width: 300,
                  child: SidebarWidget(
                    conversations: chatProvider.conversations,
                    currentConversation: chatProvider.currentConversation,
                    onConversationSelected: (conversationId) {
                      chatProvider.selectConversation(conversationId);
                    },
                    onNewConversation: () {
                      chatProvider.createNewConversation();
                    },
                    onConversationDeleted: (conversationId) {
                      chatProvider.deleteConversation(conversationId);
                    },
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
                          onPressed: () {
                            chatProvider.createNewConversation();
                          },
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
                        onMessageSent: (message) {
                          chatProvider.sendMessage(message);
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
                child: SidebarWidget(
                  conversations: context.read<ChatProvider>().conversations,
                  currentConversation:
                      context.read<ChatProvider>().currentConversation,
                  onConversationSelected: (conversationId) {
                    context
                        .read<ChatProvider>()
                        .selectConversation(conversationId);
                    Navigator.pop(context);
                  },
                  onNewConversation: () {
                    context.read<ChatProvider>().createNewConversation();
                  },
                  onConversationDeleted: (conversationId) {
                    context
                        .read<ChatProvider>()
                        .deleteConversation(conversationId);
                  },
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
              color: Theme.of(context).colorScheme.primary.withValues(
                    alpha: 0.6,
                  ),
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
                    color: Theme.of(context).colorScheme.onSurface.withValues(
                          alpha: 0.7,
                        ),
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
  Widget _buildChatMessages(ChatProvider chatProvider) {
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
      itemBuilder: (context, index) {
        final message = messages[index];
        return ChatMessageWidget(
          message: message,
          isLast: index == messages.length - 1,
        );
      },
    );
  }
}
