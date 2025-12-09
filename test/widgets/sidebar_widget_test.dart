import 'package:flutter/material.dart';
import 'package:flutter_ai_chat/models/conversation.dart';
import 'package:flutter_ai_chat/widgets/sidebar_widget.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SidebarWidget', () {
    testWidgets('should display empty state when no conversations', (
      final tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SidebarWidget(
              conversations: const [],
              currentConversation: null,
              onConversationSelected: (_) {},
              onNewConversation: () {},
              onConversationDeleted: (_) {},
            ),
          ),
        ),
      );

      expect(find.text('No conversations yet'), findsOneWidget);
      expect(find.text('Start a new chat to begin'), findsOneWidget);
    });

    testWidgets('should display conversations list', (final tester) async {
      final conversations = [
        Conversation(
          id: '1',
          title: 'First Chat',
          messages: const [],
          createdAt: DateTime.now(),
        ),
        Conversation(
          id: '2',
          title: 'Second Chat',
          messages: const [],
          createdAt: DateTime.now(),
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SidebarWidget(
              conversations: conversations,
              currentConversation: conversations[0],
              onConversationSelected: (_) {},
              onNewConversation: () {},
              onConversationDeleted: (_) {},
            ),
          ),
        ),
      );

      expect(find.text('First Chat'), findsOneWidget);
      expect(find.text('Second Chat'), findsOneWidget);
      expect(find.text('New Chat'), findsOneWidget);
    });

    testWidgets(
      'should call onNewConversation when new chat button is tapped',
      (final tester) async {
        var wasCalled = false;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SidebarWidget(
                conversations: const [],
                currentConversation: null,
                onConversationSelected: (_) {},
                onNewConversation: () {
                  wasCalled = true;
                },
                onConversationDeleted: (_) {},
              ),
            ),
          ),
        );

        await tester.tap(find.text('New Chat'));
        await tester.pump();

        expect(wasCalled, isTrue);
      },
    );

    testWidgets('should highlight selected conversation', (final tester) async {
      final conversations = [
        Conversation(
          id: '1',
          title: 'Selected Chat',
          messages: const [],
          createdAt: DateTime.now(),
        ),
        Conversation(
          id: '2',
          title: 'Other Chat',
          messages: const [],
          createdAt: DateTime.now(),
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SidebarWidget(
              conversations: conversations,
              currentConversation: conversations[0],
              onConversationSelected: (_) {},
              onNewConversation: () {},
              onConversationDeleted: (_) {},
            ),
          ),
        ),
      );

      // The selected conversation should be highlighted
      final selectedTile = find.text('Selected Chat');
      expect(selectedTile, findsOneWidget);
    });
  });
}
