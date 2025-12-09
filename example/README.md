# Flutter AI Chat - Example App

This example demonstrates all features of the Flutter AI Chat package.

## Features Showcased

### ✅ AI Chat Interface
- Real-time chat with AI using OpenAI API
- Streaming responses that appear as they're generated
- Message history and conversation flow

### ✅ Conversation Management
- Create new conversations
- Switch between multiple conversations
- Delete conversations
- Sidebar navigation (desktop) and drawer (mobile)

### ✅ Modern UI/UX
- Material Design 3 interface
- Light and dark theme support
- Theme toggle button in app bar
- Responsive design that adapts to screen size

### ✅ API Key Configuration
- Configure API key via settings dialog
- Support for `.env` file (set `OPENAI_API_KEY`)
- Secure key input with validation

### ✅ Error Handling
- Error messages displayed prominently
- Clear error states
- User-friendly error messages

### ✅ Loading States
- Loading indicators during AI responses
- Disabled input during processing
- Visual feedback for all async operations

## Running the Example

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Configure API Key:**
   
   Option 1: Create a `.env` file in the project root:
   ```env
   OPENAI_API_KEY=your_openai_api_key_here
   ```
   
   Option 2: Use the settings button in the app to configure it manually.

3. **Run the example:**
   ```bash
   flutter run -d <device>
   ```

   Or run from the example directory:
   ```bash
   cd example
   flutter run
   ```

## Testing Features

1. **Start a Conversation:**
   - Click "Start New Chat" or the "+" button
   - Type a message and send it
   - Watch the AI response stream in real-time

2. **Manage Conversations:**
   - Create multiple conversations
   - Switch between them using the sidebar/drawer
   - Delete conversations using the menu (three dots)

3. **Theme Toggle:**
   - Click the theme icon in the app bar
   - Switch between light and dark modes

4. **Responsive Design:**
   - Resize the window to see the layout adapt
   - On mobile/small screens, use the drawer menu
   - On desktop/large screens, see the sidebar

5. **API Key Configuration:**
   - Click the settings icon
   - Enter your OpenAI API key
   - Start chatting immediately

## Code Structure

The example uses all exported components from the package:

- `ChatProvider` - State management for conversations
- `ChatScreen` - Main chat interface (can be used directly)
- `SidebarWidget` - Conversation list sidebar
- `ChatMessageWidget` - Individual message display
- `ChatInputWidget` - Message input field
- `AppTheme` - Theme configuration
- `AIService` - AI API integration

## Notes

- The example is fully functional and ready to use
- All features from the README are demonstrated
- The code is well-commented for learning purposes
- Error handling is included for production-like scenarios

