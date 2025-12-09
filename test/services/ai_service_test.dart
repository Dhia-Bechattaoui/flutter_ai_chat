import 'package:flutter_ai_chat/services/ai_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AIService', () {
    late AIService aiService;

    setUp(() {
      aiService = AIService();
    });

    test('should initialize with null API key', () {
      expect(aiService.apiKey, isNull);
    });

    test('should set API key', () {
      const testApiKey = 'test-api-key-123';
      aiService.apiKey = testApiKey;
      expect(aiService.apiKey, equals(testApiKey));
    });

    test(
      'sendMessage should throw exception when API key is not set',
      () async {
        expect(() => aiService.sendMessage('Hello'), throwsA(isA<Exception>()));
      },
    );

    test(
      'sendMessageStream should throw exception when API key is not set',
      () async {
        final stream = aiService.sendMessageStream('Hello');
        expect(() async => stream.first, throwsA(isA<Exception>()));
      },
    );

    test(
      'testConnection should return false when API key is not set',
      () async {
        final result = await aiService.testConnection();
        expect(result, isFalse);
      },
    );
  });
}
