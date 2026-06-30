class AppConstants {
  // অ্যাপের সাধারণ তথ্য
  static const String appName = "SmartQr";
  static const String appVersion = "1.0.0";

  // API এবং Firebase সংক্রান্ত কনস্ট্যান্ট
  static const String baseUrl = "https://api.smartqr.com/"; // উদাহরণ স্বরূপ
  static const int connectTimeout = 30; // সেকেন্ড
  static const int receiveTimeout = 30; // সেকেন্ড

  // স্টোরেজ লিমিট কনস্ট্যান্ট (যা আপনি অ্যাডমিন কন্ট্রোল থেকে পরিবর্তন করবেন)
  static const int mode2FreeLimitMB = 3072; // 3GB in MB
  static const int mode3InitialFreeLimitMB = 200; // 200MB

  // অ্যানিমেশন এবং টাইমার
  static const Duration splashDelay = Duration(seconds: 3);
  static const Duration autoLockTimerDefault = Duration(seconds: 30);

  // ডিফল্ট মান
  static const String defaultLanguage = 'bn';
  static const String defaultDateFormat = 'dd/MM/yyyy';
}

class ApiEndpoints {
  static const String login = "/auth/login";
  static const String register = "/auth/register";
  static const String uploadFile = "/storage/upload";
  // আপনার প্রয়োজন অনুযায়ী বাকি এন্ডপয়েন্ট এখানে যোগ করুন
}

class StorageKeys {
  static const String authToken = "auth_token";
  static const String userProfile = "user_profile";
  static const String themeMode = "theme_mode";
  static const String isBiometricEnabled = "is_biometric_enabled";
}