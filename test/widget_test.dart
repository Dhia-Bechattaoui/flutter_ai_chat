import 'package:flutter_ai_chat/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Flutter AI Chat smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FlutterAIChatApp());

    // Verify that the welcome screen is displayed initially
    expect(find.text('Welcome to Flutter AI Chat'), findsOneWidget);
    expect(
      find.text('Start a new conversation to begin chatting with AI'),
      findsOneWidget,
    );

    // Verify that the start new chat button is present
    expect(find.text('Start New Chat'), findsOneWidget);
  });

  testWidgets('New conversation creation test', (WidgetTester tester) async {
    await tester.pumpWidget(const FlutterAIChatApp());

    // Tap the start new chat button
    await tester.tap(find.text('Start New Chat'));
    await tester.pump();

    // Verify that the chat interface is now displayed
    expect(find.text('New Chat'), findsAtLeastNWidgets(1));
  });
}
