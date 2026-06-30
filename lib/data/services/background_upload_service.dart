import 'dart:async';

import '../../core/network/network_helper.dart';
import 'retry_manager.dart';
import 'upload_service.dart';

class BackgroundUploadService {
  BackgroundUploadService._();

  static final BackgroundUploadService instance =
      BackgroundUploadService._();

  Timer? _timer;

  bool _isRunning = false;

  bool get isRunning => _isRunning;

  // ==========================
  // Start Background Upload
  // ==========================

  void start() {
    if (_isRunning) return;

    _isRunning = true;

    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _processUploads(),
    );
  }

  // ==========================
  // Stop Service
  // ==========================

  void stop() {
    _timer?.cancel();
    _timer = null;

    _isRunning = false;
  }

  // ==========================
  // Process Queue
  // ==========================

  Future<void> _processUploads() async {
    try {
      final hasInternet =
          await NetworkHelper.hasInternet();

      if (!hasInternet) return;

      await RetryManager.instance.processQueue();
    } catch (_) {}
  }

  // ==========================
  // Force Upload
  // ==========================

  Future<void> uploadNow() async {
    await _processUploads();
  }

  // ==========================
  // Add Upload Task
  // ==========================

  void addTask(
    UploadTaskModel task,
  ) {
    RetryManager.instance.addTask(task);
  }
}