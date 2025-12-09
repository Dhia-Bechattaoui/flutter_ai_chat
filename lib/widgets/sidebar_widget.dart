import 'package:flutter/material.dart';
import '../models/conversation.dart';

/// A sidebar widget for managing chat conversations.
///
/// This widget displays a list of conversations with options to:
/// - Create new conversations
/// - Select existing conversations
/// - Delete conversations
/// - Navigate between different chat sessions
///
/// Example:
/// ```dart
/// SidebarWidget(
///   conversations: conversationList,
///   currentConversation: selectedConversation,
///   onConversationSelected: (id) => selectConversation(id),
///   onNewConversation: () => createNewConversation(),
///   onConversationDeleted: (id) => deleteConversation(id),
/// )
/// ```
class SidebarWidget extends StatelessWidget {
  /// Creates a new sidebar widget.
  ///
  /// All callback parameters are required:
  /// - [conversations]: List of all available conversations
  /// - [currentConversation]: Currently selected conversation
  /// - [onConversationSelected]: Callback when a conversation is selected
  /// - [onNewConversation]: Callback to create a new conversation
  /// - [onConversationDeleted]: Callback to delete a conversation
  const SidebarWidget({
    required this.conversations,
    required this.currentConversation,
    required this.onConversationSelected,
    required this.onNewConversation,
    required this.onConversationDeleted,
    super.key,
  });

  /// List of all available conversations.
  final List<Conversation> conversations;

  /// The currently selected conversation.
  ///
  /// This conversation will be highlighted in the UI.
  final Conversation? currentConversation;

  /// Callback function called when a conversation is selected.
  ///
  /// Receives the conversation ID as a parameter.
  final void Function(String) onConversationSelected;

  /// Callback function called when creating a new conversation.
  ///
  /// This function should handle the creation logic.
  final VoidCallback onNewConversation;

  /// Callback function called when deleting a conversation.
  ///
  /// Receives the conversation ID as a parameter.
  final void Function(String) onConversationDeleted;

  @override
  Widget build(final BuildContext context) => ColoredBox(
    color: Theme.of(context).colorScheme.surface,
    child: Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            border: Border(
              bottom: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.2),
              ),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.chat_bubble,
                color: Theme.of(context).colorScheme.onPrimary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Conversations',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        // New chat button
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onNewConversation,
              icon: const Icon(Icons.add),
              label: const Text('New Chat'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ),

        // Conversation list
        Expanded(
          child: conversations.isEmpty
              ? _buildEmptyState(context)
              : ListView.builder(
                  itemCount: conversations.length,
                  itemBuilder: (final context, final index) {
                    final conversation = conversations[index];
                    final isSelected =
                        currentConversation?.id == conversation.id;

                    return _buildConversationTile(
                      context,
                      conversation,
                      isSelected,
                    );
                  },
                ),
        ),
      ],
    ),
  );

  /// Builds the empty state when there are no conversations.
  ///
  /// Displays an icon and helpful text to guide users to create
  /// their first conversation.
  Widget _buildEmptyState(final BuildContext context) => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.chat_bubble_outline,
          size: 48,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        ),
        const SizedBox(height: 16),
        Text(
          'No conversations yet',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Start a new chat to begin',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ],
    ),
  );

  /// Builds an individual conversation tile in the list.
  ///
  /// Each tile displays:
  /// - Conversation title
  /// - Last message preview
  /// - Selection state
  /// - Delete option via popup menu
  ///
  /// The [context] is used for theming and navigation.
  /// The [conversation] contains the conversation data.
  /// The [isSelected] indicates if this conversation is currently active.
  Widget _buildConversationTile(
    final BuildContext context,
    final Conversation conversation,
    final bool isSelected,
  ) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: isSelected
          ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.1)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
    ),
    child: ListTile(
      leading: Icon(
        Icons.chat_bubble_outline,
        color: isSelected
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
      ),
      title: Text(
        conversation.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.onSurface,
        ),
      ),
      subtitle: Text(
        conversation.lastMessage?.content ?? 'No messages',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
          fontSize: 12,
        ),
      ),
      trailing: PopupMenuButton<String>(
        icon: Icon(
          Icons.more_vert,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
        ),
        onSelected: (final value) {
          if (value == 'delete') {
            onConversationDeleted(conversation.id);
          }
        },
        itemBuilder: (final context) => [
          const PopupMenuItem(
            value: 'delete',
            child: Row(
              children: [
                Icon(Icons.delete, size: 18),
                SizedBox(width: 8),
                Text('Delete'),
              ],
            ),
          ),
        ],
      ),
      onTap: () => onConversationSelected(conversation.id),
      selected: isSelected,
    ),
  );
}
