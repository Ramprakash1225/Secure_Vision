# Secure Vision - Deployment Guide

## Prerequisites

- Flutter SDK installed
- Node.js and npm (for Vercel CLI)
- Vercel account with credentials

## Building for Web

```bash
flutter build web --release
```

This will create a `build/web` directory with all the necessary files.

## Deployment to Vercel

### Option 1: Using Vercel CLI

1. Install Vercel CLI globally:
```bash
npm install -g vercel
```

2. Login to Vercel:
```bash
vercel login
```

3. Deploy:
```bash
cd build/web
vercel --prod
```

### Option 2: Using Vercel Dashboard

1. Go to https://vercel.com/dashboard
2. Click "Add New Project"
3. Import your Git repository or upload the `build/web` folder
4. Configure:
   - Framework Preset: Other
   - Build Command: `flutter build web --release`
   - Output Directory: `build/web`
   - Install Command: `flutter pub get`

### Vercel Configuration

Create a `vercel.json` file in the root directory:

```json
{
  "buildCommand": "flutter build web --release",
  "outputDirectory": "build/web",
  "installCommand": "flutter pub get",
  "framework": null,
  "rewrites": [
    {
      "source": "/(.*)",
      "destination": "/index.html"
    }
  ]
}
```

## Environment Variables

For production, consider moving the Gemini API key to environment variables:

1. In Vercel Dashboard, go to Project Settings > Environment Variables
2. Add: `GEMINI_API_KEY` with your API key
3. Update `lib/utils/config.dart` to read from environment variables

## Building Android APK

```bash
flutter build apk --release
```

The APK will be at: `build/app/outputs/flutter-apk/app-release.apk`

## Building iOS

```bash
flutter build ios --release
```

Note: iOS builds require macOS and Xcode.

## Testing

Run the application locally:
```bash
flutter run -d chrome
```

For mobile:
```bash
flutter run
```

## Notes

- The application is configured as a PWA (Progressive Web App)
- Logo assets should be placed in `assets/logo/` directory
- API keys are currently in `lib/utils/config.dart` - move to environment variables for production

