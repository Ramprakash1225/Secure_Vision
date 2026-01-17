class Config {
  // Store API key securely
  // In production, this should be stored in environment variables or secure storage
  // Get your API key from: https://makersuite.google.com/app/apikey
  static const String geminiApiKey = 'YOUR_GEMINI_API_KEY_HERE';
  
  // API Configuration
  static const String geminiBaseUrl = 'https://generativelanguage.googleapis.com/v1beta';
  static const String geminiModel = 'gemini-1.5-flash';
  
  // App Configuration
  static const String appName = 'Secure Vision';
  static const String appVersion = '1.0.0';
}

