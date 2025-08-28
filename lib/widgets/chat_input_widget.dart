import 'package:flutter/material.dart';

/// A widget for inputting and sending chat messages.
///
/// This widget provides a text input field with a send button,
/// supporting both manual text entry and submission via Enter key.
/// It also displays a loading indicator when the AI is processing.
///
/// Example:
/// ```dart
/// ChatInputWidget(
///   onMessageSent: (message) => print('Message: $message'),
///   isLoading: false,
/// )
/// ```
class ChatInputWidget extends StatefulWidget {
  /// Creates a new chat input widget.
  ///
  /// The [onMessageSent] callback is required and will be called
  /// when a message is submitted. The [isLoading] parameter
  /// controls the loading state display.
  const ChatInputWidget({
    super.key,
    required this.onMessageSent,
    this.isLoading = false,
  });

  /// Callback function called when a message is sent.
  ///
  /// This function receives the message text as a parameter.
  final Function(String) onMessageSent;

  /// Whether the AI is currently processing a message.
  ///
  /// When true, the input field is disabled and shows a loading indicator.
  final bool isLoading;

  @override
  State<ChatInputWidget> createState() => _ChatInputWidgetState();
}

/// State class for the ChatInputWidget.
///
/// Manages the text controller, focus node, and message submission logic.
class _ChatInputWidgetState extends State<ChatInputWidget> {
  /// Controller for the text input field.
  final TextEditingController _controller = TextEditingController();

  /// Focus node for the text input field.
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  /// Sends the current message if it's not empty and not loading.
  ///
  /// This method:
  /// - Trims whitespace from the message
  /// - Checks if the message is not empty
  /// - Checks if not currently loading
  /// - Calls the onMessageSent callback
  /// - Clears the input field
  /// - Refocuses the input field
  void _sendMessage() {
    final message = _controller.text.trim();
    if (message.isNotEmpty && !widget.isLoading) {
      widget.onMessageSent(message);
      _controller.clear();
      _focusNode.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outline.withValues(
                    alpha: 0.2,
                  ),
            ),
          ),
        ),
        child: Row(
          children: [
            // Text input field
            Expanded(
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                enabled: !widget.isLoading,
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: widget.isLoading
                      ? 'AI is thinking...'
                      : 'Type your message...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Theme.of(context)
                      .colorScheme
                      .surfaceContainerHighest
                      .withValues(alpha: 0.3),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  suffixIcon: widget.isLoading
                      ? const Padding(
                          padding: EdgeInsets.all(12),
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : null,
                ),
                onSubmitted: (_) => _sendMessage(),
              ),
            ),

            const SizedBox(width: 12),

            // Send button
            Container(
              decoration: BoxDecoration(
                color: widget.isLoading
                    ? Theme.of(context).colorScheme.primary.withValues(
                          alpha: 0.5,
                        )
                    : Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: widget.isLoading ? null : _sendMessage,
                icon: Icon(
                  widget.isLoading ? Icons.hourglass_empty : Icons.send,
                  color: Colors.white,
                ),
                tooltip: 'Send message',
              ),
            ),
          ],
        ),
      );
}
