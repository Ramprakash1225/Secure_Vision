# Secure Vision

AI-powered handwritten image parsing application built with Flutter.

## Features

- **Handwritten Text Recognition**: Accurately parse handwritten images using Gemini AI
- **Multi-language Support**: Toggle between English, Tamil, and Hindi
- **Image Analysis**: Upload multiple images for analysis with confidence scores
- **Voice Memo**: Record voice and convert to text with two modes:
  - Short voice note for billing purposes (precise, word-for-word transcription)
  - Meeting conversation analysis (summary with popular words and discussion points)
- **PDF Analysis**: Upload PDFs, extract content, and get important points summary
- **Text-to-Speech**: Listen to analysis results
- **Saved Results**: Store and manage all your analysis results locally
- **Modern UI**: Beautiful, intuitive interface with Secure Vision branding
- **Cross-platform**: Works on Web, iOS, Android, and as PWA

## Setup

1. Clone the repository:
```bash
git clone https://github.com/Ramprakash1225/Secure_Vision.git
cd Secure_Vision
```

2. Install Flutter dependencies:
```bash
flutter pub get
```

3. Run the application:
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
│   ├── analysis_result.dart
│   └── meeting_analysis_result.dart
├── providers/                # State management
│   ├── app_provider.dart
│   ├── language_provider.dart
│   └── saved_results_provider.dart
├── screens/                  # UI screens
│   ├── home_screen.dart
│   ├── image_analysis_screen.dart
│   ├── voice_memo_screen.dart
│   ├── pdf_analysis_screen.dart
│   └── saved_results_screen.dart
├── services/                 # Business logic and API services
│   ├── gemini_service.dart
│   ├── translation_service.dart
│   ├── translation_cache_service.dart
│   ├── tts_service.dart
│   ├── voice_recorder_service.dart
│   └── speech_to_text_service.dart
├── utils/                    # Utilities
│   ├── logger.dart
│   ├── theme.dart
│   ├── config.dart          # (Create from config.example.dart)
│   └── config.example.dart
└── widgets/                  # Reusable UI components
    ├── language_toggle.dart
    ├── image_upload_section.dart
    ├── analysis_results_section.dart
    ├── result_card.dart
    └── voice_memo_section_enhanced.dart
```

## API Configuration

The application uses Google's Gemini AI API:
- **Image Analysis**: `gemini-2.5-flash`
- **Voice Processing**: `gemini-2.5-flash`
- **PDF Analysis**: `gemini-2.5-flash`
- **Translation**: `gemini-2.5-pro-vision-latest`

## License

Proprietary - Secure Vision
