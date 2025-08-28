import 'package:flutter/foundation.dart';

/// Represents a single message in a chat conversation.
///
/// This class is immutable and contains all the necessary information
/// about a chat message including its content, sender type, and timestamp.
///
/// Example:
/// ```dart
/// final message = ChatMessage(
///   id: '123',
///   content: 'Hello, how are you?',
///   isUser: true,
///   timestamp: DateTime.now(),
/// );
/// ```
@immutable
class ChatMessage {
  /// Creates a new chat message.
  ///
  /// All parameters are required:
  /// - [id]: Unique identifier for the message
  /// - [content]: The text content of the message
  /// - [isUser]: Whether the message is from the user (true) or AI (false)
  /// - [timestamp]: When the message was sent
  const ChatMessage({
    required this.id,
    required this.content,
    required this.isUser,
    required this.timestamp,
  });

  /// Creates a ChatMessage from a JSON representation.
  ///
  /// The [json] parameter should contain the required fields:
  /// - 'id': String identifier
  /// - 'content': String message content
  /// - 'isUser': Boolean indicating if from user
  /// - 'timestamp': ISO 8601 formatted date string
  ///
  /// Throws a [FormatException] if the JSON is malformed.
  factory ChatMessage.fromJson(Map<String, dynamic> json) => ChatMessage(
        id: json['id'] as String,
        content: json['content'] as String,
        isUser: json['isUser'] as bool,
        timestamp: DateTime.parse(json['timestamp'] as String),
      );

  /// Unique identifier for this message.
  final String id;

  /// The text content of the message.
  final String content;

  /// Whether this message is from the user (true) or AI (false).
  final bool isUser;

  /// When this message was sent.
  final DateTime timestamp;

  /// Converts this message to a JSON representation.
  ///
  /// Returns a Map containing all the message data in JSON format.
  Map<String, dynamic> toJson() => {
        'id': id,
        'content': content,
        'isUser': isUser,
        'timestamp': timestamp.toIso8601String(),
      };

  /// Creates a copy of this message with some fields replaced.
  ///
  /// Only the specified fields will be changed; all others remain the same.
  ///
  /// Example:
  /// ```dart
  /// final updatedMessage = message.copyWith(content: 'Updated content');
  /// ```
  ChatMessage copyWith({
    String? id,
    String? content,
    bool? isUser,
    DateTime? timestamp,
  }) =>
      ChatMessage(
        id: id ?? this.id,
        content: content ?? this.content,
        isUser: isUser ?? this.isUser,
        timestamp: timestamp ?? this.timestamp,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChatMessage &&
        other.id == id &&
        other.content == content &&
        other.isUser == isUser &&
        other.timestamp == timestamp;
  }

  @override
  int get hashCode =>
      id.hashCode ^ content.hashCode ^ isUser.hashCode ^ timestamp.hashCode;

  @override
  String toString() =>
      'ChatMessage(id: $id, content: $content, isUser: $isUser, '
      'timestamp: $timestamp)';
}
