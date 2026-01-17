# Secure Vision

AI-powered handwritten image parsing application built with Flutter.

## Features

- **Handwritten Text Recognition**: Accurately parse handwritten images using Gemini AI
- **Multi-language Support**: Toggle between English, Tamil, and Hindi
- **Image Analysis**: Upload multiple images for analysis with confidence scores
- **Voice Memo**: Record voice and convert to text
- **Text-to-Speech**: Listen to analysis results
- **Modern UI**: Beautiful, intuitive interface with Secure Vision branding
- **Cross-platform**: Works on Web, iOS, Android, and as PWA

## Setup

1. Install Flutter dependencies:
```bash
flutter pub get
```

2. Run the application:
```bash
# For web
flutter run -d chrome

# For mobile
flutter run
```

## Configuration

1. Copy the example config file:
```bash
cp lib/utils/config.example.dart lib/utils/config.dart
```

2. Add your Gemini API key to `lib/utils/config.dart`:
   - Get your API key from: https://makersuite.google.com/app/apikey
   - Replace `YOUR_GEMINI_API_KEY_HERE` with your actual API key

**Note:** `lib/utils/config.dart` is excluded from version control for security. Always use the example file as a template.

## Building for Production

### Web
```bash
flutter build web --release
```

### Android APK
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart                 # Application entry point
├── models/                   # Data models
├── providers/                # State management
├── screens/                  # UI screens
├── services/                 # Business logic and API services
├── utils/                    # Utilities (logger, theme, config)
└── widgets/                  # Reusable UI components
```

## License

Proprietary - Secure Vision

