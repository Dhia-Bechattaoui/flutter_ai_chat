import 'package:flutter/material.dart';
import 'package:flutter_ai_chat/flutter_ai_chat.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Flutter AI Chat smoke test', (final tester) async {
    // Build our app with ChatScreen and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        home: MultiProvider(
          providers: [ChangeNotifierProvider(create: (_) => ChatProvider())],
          child: const ChatScreen(),
        ),
      ),
    );

    // Verify that the welcome screen is displayed initially
    expect(find.text('Welcome to Flutter AI Chat'), findsOneWidget);
    expect(
      find.text('Start a new conversation to begin chatting with AI'),
      findsOneWidget,
    );

    // Verify that the start new chat button is present
    expect(find.text('Start New Chat'), findsOneWidget);
  });

  testWidgets('New conversation creation test', (final tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MultiProvider(
          providers: [ChangeNotifierProvider(create: (_) => ChatProvider())],
          child: const ChatScreen(),
        ),
      ),
    );

    // Tap the start new chat button
    await tester.tap(find.text('Start New Chat'));
    await tester.pump();

    // Verify that the chat interface is now displayed
    expect(find.text('New Chat'), findsAtLeastNWidgets(1));
  });
}
