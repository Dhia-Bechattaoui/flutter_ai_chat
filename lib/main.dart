import 'package:flutter/material.dart';
import 'package:flutter_ai_chat/providers/chat_provider.dart';
import 'package:flutter_ai_chat/screens/chat_screen.dart';
import 'package:flutter_ai_chat/utils/theme.dart';
import 'package:provider/provider.dart';

/// Main entry point for the Flutter AI Chat application.
///
/// This function initializes and runs the Flutter AI Chat app with proper
/// provider setup and theme configuration.
void main() => runApp(const FlutterAIChatApp());

/// The main application widget for Flutter AI Chat.
///
/// This widget sets up the application with:
/// - Material Design theme support
/// - Provider state management
/// - Chat provider for managing conversations
/// - Light and dark theme support
/// - System theme mode detection
class FlutterAIChatApp extends StatelessWidget {
  /// Creates a new Flutter AI Chat application.
  ///
  /// The [key] parameter is passed to the superclass constructor.
  const FlutterAIChatApp({super.key});

  @override
  Widget build(BuildContext context) => MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ChatProvider()),
        ],
        child: MaterialApp(
          title: 'Flutter AI Chat',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          home: const ChatScreen(),
        ),
      );
}
