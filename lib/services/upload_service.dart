import 'dart:async';
import 'dart:io';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

import '../core/constants.dart';
import '../data/models/qr_item_model.dart';
import 'connectivity_service.dart';
import 'storage_service.dart';

class UploadService {
  UploadService._();
  static final UploadService instance = UploadService._();

  final _uuid = const Uuid();
  Box? _queueBox;
  Timer? _retryTimer;
  bool _isProcessing = false;

  final StreamController<UploadQueueItem> _statusController =
      StreamController<UploadQueueItem>.broadcast();

  Stream<UploadQueueItem> get onUploadStatus => _statusController.stream;

  Future<void> initialize() async {
    _queueBox = await Hive.openBox(AppConstants.uploadQueueBox);
    ConnectivityService.instance.onConnectivityChanged.listen((online) {
      if (online) _processQueue();
    });
    _startRetryTimer();
  }

  void _startRetryTimer() {
    _retryTimer?.cancel();
    _retryTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (ConnectivityService.instance.isOnline) {
        _processQueue();
      }
    });
  }

  Future<void> enqueueUpload({
    required String userId,
    required String filePath,
    required int fileSize,
    required int mode,
    String? qrItemId,
  }) async {
    final item = UploadQueueItem(
      id: _uuid.v4(),
      filePath: filePath,
      fileSize: fileSize,
      mode: mode,
      userId: userId,
      createdAt: DateTime.now(),
      qrItemId: qrItemId,
    );
    await _queueBox!.put(item.id, item.toMap());
    _statusController.add(item);

    if (ConnectivityService.instance.isOnline) {
      _processQueue();
    }
  }

  Future<void> _processQueue() async {
    if (_isProcessing || _queueBox == null) return;
    _isProcessing = true;

    try {
      final keys = _queueBox!.keys.toList();
      for (final key in keys) {
        final data = _queueBox!.get(key);
        if (data == null) continue;

        final item = UploadQueueItem.fromMap(Map<String, dynamic>.from(data));
        if (!ConnectivityService.instance.isOnline) break;

        try {
          final canUpload = await StorageService.instance.canUpload(
            item.userId,
            item.mode,
            item.fileSize,
          );
          if (!canUpload) {
            await _queueBox!.delete(key);
            continue;
          }

          await StorageService.instance.uploadToCloud(
            userId: item.userId,
            file: File(item.filePath),
            mode: item.mode,
            qrItemId: item.qrItemId ?? item.id,
          );
          await _queueBox!.delete(key);
        } catch (_) {
          if (item.retryCount >= AppConstants.maxRetryAttempts) {
            await _queueBox!.delete(key);
          } else {
            await _queueBox!.put(
              key,
              item.copyWith(retryCount: item.retryCount + 1).toMap(),
            );
          }
        }
      }
    } finally {
      _isProcessing = false;
    }
  }

  Future<void> retryUpload(String itemId) async {
    await _processQueue();
  }

  List<UploadQueueItem> getPendingItems() {
    if (_queueBox == null) return [];
    return _queueBox!.values
        .map((e) => UploadQueueItem.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  void dispose() {
    _retryTimer?.cancel();
    _statusController.close();
  }
}

class RetryManager {
  RetryManager._();
  static final RetryManager instance = RetryManager._();

  int getRetryDelay(int attempt) {
    final intervals = AppConstants.retryIntervalsSeconds;
    if (attempt >= intervals.length) {
      return intervals.last;
    }
    return intervals[attempt];
  }

  bool shouldRetry(int attempt) => attempt < AppConstants.maxRetryAttempts;
}
