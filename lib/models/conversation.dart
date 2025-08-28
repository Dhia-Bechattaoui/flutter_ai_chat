import 'package:flutter/foundation.dart';
import 'package:flutter_ai_chat/models/chat_message.dart';

/// Represents a conversation between a user and an AI assistant.
///
/// A conversation contains multiple messages and maintains metadata
/// such as title, creation date, and last update time.
///
/// Example:
/// ```dart
/// final conversation = Conversation(
///   id: 'conv_123',
///   title: 'New Chat',
///   messages: [],
///   createdAt: DateTime.now(),
/// );
/// ```
@immutable
class Conversation {
  /// Creates a new conversation.
  ///
  /// All parameters are required except [updatedAt]:
  /// - [id]: Unique identifier for the conversation
  /// - [title]: Display title for the conversation
  /// - [messages]: List of messages in the conversation
  /// - [createdAt]: When the conversation was created
  /// - [updatedAt]: When the conversation was last updated (optional)
  const Conversation({
    required this.id,
    required this.title,
    required this.messages,
    required this.createdAt,
    this.updatedAt,
  });

  /// Creates a Conversation from a JSON representation.
  ///
  /// The [json] parameter should contain the required fields:
  /// - 'id': String identifier
  /// - 'title': String title
  /// - 'messages': List of message objects
  /// - 'createdAt': ISO 8601 formatted date string
  /// - 'updatedAt': ISO 8601 formatted date string (optional)
  ///
  /// Throws a [FormatException] if the JSON is malformed.
  factory Conversation.fromJson(Map<String, dynamic> json) => Conversation(
        id: json['id'] as String,
        title: json['title'] as String,
        messages: (json['messages'] as List<dynamic>)
            .map((msg) => ChatMessage.fromJson(
                  msg as Map<String, dynamic>,
                ))
            .toList(),
        createdAt: DateTime.parse(json['createdAt'] as String),
        updatedAt: json['updatedAt'] != null
            ? DateTime.parse(json['updatedAt'] as String)
            : null,
      );

  /// Unique identifier for this conversation.
  final String id;

  /// Display title for the conversation.
  ///
  /// This can be updated as the conversation progresses.
  final String title;

  /// List of all messages in this conversation.
  ///
  /// Messages are stored in chronological order.
  final List<ChatMessage> messages;

  /// When this conversation was created.
  final DateTime createdAt;

  /// When this conversation was last updated.
  ///
  /// This is automatically updated when messages are added or the title
  /// changes.
  final DateTime? updatedAt;

  /// Converts this conversation to a JSON representation.
  ///
  /// Returns a Map containing all the conversation data in JSON format.
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'messages': messages.map((msg) => msg.toJson()).toList(),
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };

  /// Creates a copy of this conversation with some fields replaced.
  ///
  /// Only the specified fields will be changed; all others remain the same.
  ///
  /// Example:
  /// ```dart
  /// final updatedConversation = conversation.copyWith(title: 'New Title');
  /// ```
  Conversation copyWith({
    String? id,
    String? title,
    List<ChatMessage>? messages,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Conversation(
        id: id ?? this.id,
        title: title ?? this.title,
        messages: messages ?? this.messages,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  /// Adds a new message to this conversation.
  ///
  /// The [message] is added to the end of the messages list,
  /// and the [updatedAt] timestamp is automatically updated.
  Conversation addMessage(ChatMessage message) => copyWith(
        messages: [...messages, message],
        updatedAt: DateTime.now(),
      );

  /// Updates the title of this conversation.
  ///
  /// The [newTitle] replaces the current title, and the [updatedAt]
  /// timestamp is automatically updated.
  Conversation updateTitle(String newTitle) => copyWith(
        title: newTitle,
        updatedAt: DateTime.now(),
      );

  /// Whether this conversation has no messages.
  bool get isEmpty => messages.isEmpty;

  /// The total number of messages in this conversation.
  int get messageCount => messages.length;

  /// The last message in this conversation, if any.
  ///
  /// Returns null if the conversation is empty.
  ChatMessage? get lastMessage => messages.isNotEmpty ? messages.last : null;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Conversation &&
        other.id == id &&
        other.title == title &&
        other.messages == messages &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode =>
      id.hashCode ^
      title.hashCode ^
      messages.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;

  @override
  String toString() =>
      'Conversation(id: $id, title: $title, messageCount: $messageCount, '
      'createdAt: $createdAt)';
}
