#!/bin/bash

# Flutter AI Chat - Project Initialization Script
# This script sets up the complete project structure

set -e

echo "🚀 Initializing Flutter AI Chat Project..."
echo "=========================================="

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first."
    echo "   Visit: https://flutter.dev/docs/get-started/install"
    exit 1
fi

# Check Flutter version
FLUTTER_VERSION=$(flutter --version | grep -o "Flutter [0-9]\+\.[0-9]\+\.[0-9]\+" | head -1)
echo "📱 Found $FLUTTER_VERSION"

# Create necessary directories
echo "📁 Creating project structure..."
mkdir -p assets/{config,fonts,icons,images}
mkdir -p lib/{models,providers,screens,services,utils,widgets}
mkdir -p test
mkdir -p scripts
mkdir -p docs

# Initialize Flutter project if not already done
if [ ! -f "pubspec.yaml" ]; then
    echo "📦 Initializing Flutter project..."
    flutter create . --project-name flutter_ai_chat --org com.example
fi

# Get dependencies
echo "📦 Installing dependencies..."
flutter pub get

# Make scripts executable
echo "🔧 Making scripts executable..."
chmod +x scripts/*.sh

# Create .env file template
if [ ! -f "assets/config/.env" ]; then
    echo "⚙️  Creating environment configuration..."
    cat > assets/config/.env << EOF
# OpenAI API Configuration
# Get your API key from: https://platform.openai.com/api-keys
OPENAI_API_KEY=your_openai_api_key_here

# API Configuration
OPENAI_BASE_URL=https://api.openai.com/v1
OPENAI_MODEL=gpt-3.5-turbo
OPENAI_MAX_TOKENS=1000
OPENAI_TEMPERATURE=0.7

# App Configuration
APP_NAME=Flutter AI Chat
APP_VERSION=0.0.1
APP_ENVIRONMENT=development

# Feature Flags
ENABLE_STREAMING=true
ENABLE_CONVERSATION_HISTORY=true
ENABLE_MARKDOWN_RENDERING=true
EOF
    echo "✅ Created assets/config/.env (please update with your API key)"
fi

# Run initial analysis
echo "🔍 Running initial analysis..."
flutter analyze

echo ""
echo "🎉 Project initialization complete!"
echo "=================================="
echo ""
echo "📋 Next steps:"
echo "1. Update assets/config/.env with your OpenAI API key"
echo "2. Run 'flutter run' to test the app"
echo "3. Run 'scripts/analyze.sh' for full quality analysis"
echo ""
echo "📚 Documentation:"
echo "- README.md - Project overview and setup"
echo "- PROJECT_SUMMARY.md - Comprehensive project details"
echo "- CHANGELOG.md - Version history"
echo ""
echo "🚀 Happy coding!"
