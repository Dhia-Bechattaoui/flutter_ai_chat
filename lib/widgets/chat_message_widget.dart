import 'package:flutter/material.dart';
import 'package:flutter_ai_chat/models/chat_message.dart';

/// A widget for displaying individual chat messages.
///
/// This widget renders chat messages with different styling for user
/// and AI messages, including avatars, timestamps, and message bubbles.
/// AI messages are selectable for easy copying.
///
/// Example:
/// ```dart
/// ChatMessageWidget(
///   message: chatMessage,
///   isLast: true,
/// )
/// ```
class ChatMessageWidget extends StatelessWidget {
  /// Creates a new chat message widget.
  ///
  /// The [message] parameter is required and contains the message data.
  /// The [isLast] parameter indicates if this is the last message
  /// in the conversation (useful for spacing).
  const ChatMessageWidget({
    super.key,
    required this.message,
    this.isLast = false,
  });

  /// The chat message to display.
  final ChatMessage message;

  /// Whether this is the last message in the conversation.
  ///
  /// This can be used for special styling or spacing.
  final bool isLast;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            CircleAvatar(
              radius: 20,
              backgroundColor: message.isUser
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.secondary,
              child: Icon(
                message.isUser ? Icons.person : Icons.smart_toy,
                color: Colors.white,
                size: 20,
              ),
            ),

            const SizedBox(width: 12),

            // Message content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Username and timestamp
                  Row(
                    children: [
                      Text(
                        message.isUser ? 'You' : 'AI Assistant',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatTimestamp(message.timestamp),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.6),
                            ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Message bubble
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: message.isUser
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: !message.isUser
                          ? Border.all(
                              color: Theme.of(context)
                                  .colorScheme
                                  .outline
                                  .withValues(alpha: 0.2),
                            )
                          : null,
                    ),
                    child: message.isUser
                        ? Text(
                            message.content,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                ),
                          )
                        : SelectableText(
                            message.content,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  /// Formats a timestamp into a human-readable relative time string.
  ///
  /// Converts the [timestamp] to a relative format like "2h ago" or "Just now".
  ///
  /// Examples:
  /// - "Just now" for messages less than a minute old
  /// - "5m ago" for messages 5 minutes old
  /// - "2h ago" for messages 2 hours old
  /// - "3d ago" for messages 3 days old
  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
