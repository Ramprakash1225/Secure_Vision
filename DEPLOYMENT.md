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

## Environment Variables & Security

### ⚠️ IMPORTANT: API Key Security

**Never commit API keys to version control!** The `lib/utils/config.dart` file is gitignored for security.

### Setting Up Environment Variables in Vercel

For production deployment, you have two options:

#### Option 1: Current Setup (Local Config File)
The current setup uses `lib/utils/config.dart` which is gitignored:
- ✅ Works for local development
- ⚠️ For production, the API key is embedded in the build
- ⚠️ Less secure for public deployments

**To use this approach:**
1. Ensure `lib/utils/config.dart` contains your API key (already gitignored)
2. Build and deploy normally
3. The API key will be in the compiled JavaScript (visible in browser)

#### Option 2: Backend Proxy (Recommended for Production)
For maximum security, create a backend API that proxies requests:

1. Create a serverless function in Vercel (e.g., `api/gemini-proxy.ts`)
2. Store API key in Vercel Environment Variables
3. Update `GeminiService` to call your proxy endpoint instead of Gemini directly
4. API key never reaches the client

**To set up Vercel Environment Variables:**
1. Go to Vercel Dashboard > Your Project > Settings > Environment Variables
2. Add: `GEMINI_API_KEY` = `your_api_key_here`
3. Select environments: Production, Preview, Development
4. Use in your serverless functions via `process.env.GEMINI_API_KEY`

### Security Checklist Before Deployment

- [ ] Verify `lib/utils/config.dart` is in `.gitignore` ✅
- [ ] Verify no API keys in tracked files ✅
- [ ] Set up Vercel environment variables (if using backend proxy)
- [ ] Test deployment in preview environment first
- [ ] Monitor API usage after deployment
- [ ] Review SECURITY.md for best practices

See `SECURITY.md` for detailed security guidelines.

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

