# Flutter AI Chat

A modern, cross-platform AI chat interface built with Flutter that supports streaming responses and conversation management.

<img src="assets/example.gif" width="300" alt="Flutter AI Chat Example">

## Features

- 🤖 **AI Chat Interface** - Chat with AI models using OpenAI API
- 📱 **Cross-Platform Support** - Works on iOS, Android, Web, Windows, macOS, and Linux
- 🌊 **Streaming Responses** - Real-time AI responses with streaming support
- 💬 **Conversation Management** - Create, manage, and organize chat conversations
- 🎨 **Modern UI/UX** - Beautiful Material Design 3 interface with light/dark themes
- 📱 **Responsive Design** - Adapts to different screen sizes and orientations
- 🔒 **Secure** - Secure API key management and data handling
- ⚡ **Web Optimized** - Optimized web build with CanvasKit renderer for better performance
- 🧪 **High Quality** - Analyzed with Pana, Flutter analyze, and Dart analysis

## Preview

<img src="assets/example.gif" width="300" alt="Flutter AI Chat Example Preview">

## Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| iOS | ✅ Supported | iPhone and iPad |
| Android | ✅ Supported | Phone and Tablet |
| Web | ✅ Supported | Chrome, Firefox, Safari, Edge |
| Windows | ✅ Supported | Desktop |
| macOS | ✅ Supported | Desktop |
| Linux | ✅ Supported | Desktop |

## Getting Started

### Prerequisites

- Flutter SDK: >=3.32.0
- Dart SDK: >=3.8.0
- OpenAI API Key (for AI functionality)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/Dhia-Bechattaoui/flutter_ai_chat.git
cd flutter_ai_chat
```

2. Install dependencies:
```bash
flutter pub get
```

3. Configure your OpenAI API key:
   - Create a `.env` file in the root directory (for package-level usage)
   - Add your API key: `OPENAI_API_KEY=your_api_key_here`
   - For the example app, place the `.env` inside `example/.env`

4. Run the example app (recommended to see all features):
```bash
cd example
flutter run
```

5. Use the package in your app:
```yaml
dependencies:
  flutter_ai_chat: ^0.1.0
```

### Web Deployment

For web deployment with optimized rendering:

```bash
flutter build web --web-renderer canvaskit
```

This uses CanvasKit renderer for better performance and consistency across browsers.

## Configuration

### Environment Variables

Create a `.env` file in the root directory:

```env
OPENAI_API_KEY=your_openai_api_key_here
```

For the example app, place the file at `example/.env` with the same key.

### API Configuration

The app is configured to use OpenAI's GPT models by default. You can modify the configuration in `lib/services/ai_service.dart` (model, base URL, timeouts, headers).

## Architecture

The project follows a clean architecture pattern with the following structure:

```
lib/
├── flutter_ai_chat.dart     # Package exports
├── models/                   # Data models
│   ├── chat_message.dart    # Chat message model
│   └── conversation.dart    # Conversation model
├── providers/               # State management
│   └── chat_provider.dart  # Chat state provider
├── screens/                 # UI screens
│   └── chat_screen.dart    # Main chat interface
├── services/                # Business logic
│   └── ai_service.dart     # AI API service
├── utils/                   # Utilities
│   └── theme.dart          # App theme configuration
└── widgets/                 # Reusable widgets
    ├── chat_input_widget.dart
    ├── chat_message_widget.dart
    └── sidebar_widget.dart
```

## Dependencies

### Core Dependencies
- `flutter` - Flutter SDK
- `provider` - State management
- `http` - HTTP client for API calls
- `dio` - HTTP client (used for streaming responses)
- `shared_preferences` / `sqflite` - Local storage
- `flutter_markdown_plus` - Markdown rendering for AI responses
- `flutter_dotenv` - Environment variable management

### Development Dependencies
- `flutter_lints` - Code quality rules
- `flutter_test` - Testing framework
- `mockito` - Mocking for tests
- `dartdoc` - Documentation generation

## Quality Assurance

This project maintains high code quality standards:

- ✅ **Pana Analysis** - Full score compliance
- ✅ **Flutter Analyze** - No analysis issues
- ✅ **Dart Analysis** - Clean code standards
- ✅ **Linting** - Strict linting rules
- ✅ **Testing** - Comprehensive test coverage including unit tests for services, models, and providers

## Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'Add amazing feature'`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

## Testing

Run the test suite:

```bash
flutter test
```

Run with coverage:

```bash
flutter test --coverage
```

## Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release --web-renderer canvaskit
```

### Desktop
```bash
flutter build windows --release
flutter build macos --release
flutter build linux --release
```

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Flutter team for the amazing framework
- OpenAI for providing the AI API
- Material Design team for the design system
- All contributors and supporters

## Support

If you encounter any issues or have questions:

1. Check the [Issues](https://github.com/Dhia-Bechattaoui/flutter_ai_chat/issues) page
2. Create a new issue with detailed information
3. Contact the maintainer: [Dhia-Bechattaoui](https://github.com/Dhia-Bechattaoui)

## Roadmap

- [ ] Voice input support
- [ ] Image generation integration
- [ ] Multi-language support
- [ ] Offline mode
- [ ] Advanced conversation analytics
- [ ] Plugin system for custom AI providers

---

**Made with ❤️ using Flutter**
