import 'package:firebase_analytics/firebase_analytics.dart';

class AnalyticsService {
  AnalyticsService._();

  static final AnalyticsService instance =
      AnalyticsService._();

  final FirebaseAnalytics _analytics =
      FirebaseAnalytics.instance;

  // ==========================
  // App Events
  // ==========================

  Future<void> logAppOpen() async {
    await _analytics.logAppOpen();
  }

  // ==========================
  // Authentication
  // ==========================

  Future<void> logLogin({
    required String method,
  }) async {
    await _analytics.logLogin(
      loginMethod: method,
    );
  }

  Future<void> logSignUp({
    required String method,
  }) async {
    await _analytics.logSignUp(
      signUpMethod: method,
    );
  }

  // ==========================
  // QR Events
  // ==========================

  Future<void> logQrCreated({
    required String qrType,
    required int mode,
  }) async {
    await _analytics.logEvent(
      name: 'qr_created',
      parameters: {
        'qr_type': qrType,
        'mode': mode,
      },
    );
  }

  Future<void> logQrScanned({
    required String qrType,
  }) async {
    await _analytics.logEvent(
      name: 'qr_scanned',
      parameters: {
        'qr_type': qrType,
      },
    );
  }

  Future<void> logQrShared() async {
    await _analytics.logEvent(
      name: 'qr_shared',
    );
  }

  Future<void> logQrDeleted() async {
    await _analytics.logEvent(
      name: 'qr_deleted',
    );
  }

  // ==========================
  // File Events
  // ==========================

  Future<void> logFileUpload({
    required String fileType,
    required int fileSize,
    required int mode,
  }) async {
    await _analytics.logEvent(
      name: 'file_uploaded',
      parameters: {
        'file_type': fileType,
        'file_size': fileSize,
        'mode': mode,
      },
    );
  }

  Future<void> logFileDownload({
    required String fileType,
  }) async {
    await _analytics.logEvent(
      name: 'file_downloaded',
      parameters: {
        'file_type': fileType,
      },
    );
  }

  Future<void> logFileDeleted() async {
    await _analytics.logEvent(
      name: 'file_deleted',
    );
  }

  // ==========================
  // Sync Events
  // ==========================

  Future<void> logSyncStarted() async {
    await _analytics.logEvent(
      name: 'sync_started',
    );
  }

  Future<void> logSyncSuccess() async {
    await _analytics.logEvent(
      name: 'sync_success',
    );
  }

  Future<void> logSyncFailed({
    String? reason,
  }) async {
    await _analytics.logEvent(
      name: 'sync_failed',
      parameters: {
        'reason': reason,
      },
    );
  }

  // ==========================
  // Premium Events
  // ==========================

  Future<void> logPremiumUpgrade({
    required String plan,
  }) async {
    await _analytics.logEvent(
      name: 'premium_upgrade',
      parameters: {
        'plan': plan,
      },
    );
  }

  Future<void> logSubscriptionRenewed({
    required String plan,
  }) async {
    await _analytics.logEvent(
      name: 'subscription_renewed',
      parameters: {
        'plan': plan,
      },
    );
  }

  // ==========================
  // Storage Events
  // ==========================

  Future<void> logStorageLimitReached() async {
    await _analytics.logEvent(
      name: 'storage_limit_reached',
    );
  }

  // ==========================
  // Error Tracking
  // ==========================

  Future<void> logError({
    required String error,
  }) async {
    await _analytics.logEvent(
      name: 'app_error',
      parameters: {
        'error': error,
      },
    );
  }

  // ==========================
  // User Properties
  // ==========================

  Future<void> setUserId(
    String userId,
  ) async {
    await _analytics.setUserId(
      id: userId,
    );
  }

  Future<void> setUserType(
    String userType,
  ) async {
    await _analytics.setUserProperty(
      name: 'user_type',
      value: userType,
    );
  }

  Future<void> setAppMode(
    String mode,
  ) async {
    await _analytics.setUserProperty(
      name: 'app_mode',
      value: mode,
    );
  }
}