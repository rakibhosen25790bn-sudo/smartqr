class AppConstants {
  AppConstants._();

  static const double borderRadius = 16.0;
  static const double defaultPadding = 16.0;
  static const double bottomNavHeight = 70.0;

  // Storage limits (bytes)
  static const int mode1DefaultLimit = 0; // device dependent
  static const int mode2FreeLimit = 3 * 1024 * 1024 * 1024; // 3 GB
  static const int mode3InitialLimit = 200 * 1024 * 1024; // 200 MB

  // Retry config
  static const int maxRetryAttempts = 10;
  static const List<int> retryIntervalsSeconds = [5, 10, 30, 60, 120];

  // Auto lock options (seconds)
  static const List<int> autoLockOptions = [30, 60, 120, 300, 600];

  // Supported locales
  static const String defaultLocale = 'bn';
  static const List<String> supportedLocales = ['bn', 'en', 'hi'];

  // QR types
  static const String qrTypeText = 'text';
  static const String qrTypeLink = 'link';
  static const String qrTypeFile = 'file';
  static const String qrTypeWifi = 'wifi';
  static const String qrTypeContact = 'contact';
  static const String qrTypeAppData = 'app_data';

  // Modes
  static const int mode1 = 1;
  static const int mode2 = 2;
  static const int mode3 = 3;

  // Subscription
  static const String planFree = 'free';
  static const String planPremium = 'premium';

  // Sync status
  static const String syncUploading = 'uploading';
  static const String syncSynced = 'synced';
  static const String syncFailed = 'failed';
  static const String syncPending = 'pending';

  // Hive boxes
  static const String qrBoxName = 'qr_items';
  static const String uploadQueueBox = 'upload_queue';
  static const String settingsBox = 'settings';
  static const String scanHistoryBox = 'scan_history';
}

enum AppMode { mode1, mode2, mode3 }

enum QrContentType { text, link, file, wifi, contact, appData }

enum SyncStatus { uploading, synced, failed, pending }

enum SubscriptionStatus { active, pending, expired }

enum AccountType { free, premium }
