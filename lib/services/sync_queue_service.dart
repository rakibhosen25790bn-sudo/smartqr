import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../core/constants.dart';
import '../models/qr_item_model.dart';
import '../models/upload_queue_item.dart';

enum SyncStatus { idle, syncing, error }

class SyncQueueService {
  SyncQueueService._();
  static final SyncQueueService instance = SyncQueueService._();

  final Connectivity _connectivity = Connectivity();
  Timer? _syncTimer;
  SyncStatus _status = SyncStatus.idle;
  final StreamController<SyncStatus> _statusController = StreamController<SyncStatus>.broadcast();

  Stream<SyncStatus> get statusStream => _statusController.stream;
  SyncStatus get status => _status;

  Future<void> initialize() async {
    // Listen to connectivity changes
    _connectivity.onConnectivityChanged.listen((result) async {
      if (result != ConnectivityResult.none) {
        // Back online, start syncing
        await processQueue();
      }
    });

    // Periodic sync check (every 30 seconds)
    _syncTimer = Timer.periodic(const Duration(seconds: 30), (_) async {
      await processQueue();
    });
  }

  /// Add item to upload queue
  Future<void> addToQueue(UploadQueueItem item) async {
    final box = await Hive.openBox(AppConstants.uploadQueueBox);
    await box.put(item.id, item.toMap());
    _updateStatus(SyncStatus.idle);
  }

  /// Process the upload queue
  Future<void> processQueue() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      _updateStatus(SyncStatus.idle);
      return;
    }

    if (_status == SyncStatus.syncing) return;

    _updateStatus(SyncStatus.syncing);

    try {
      final box = await Hive.openBox(AppConstants.uploadQueueBox);
      final items = box.values.map((map) => UploadQueueItem.fromMap(map)).toList();

      for (final item in items) {
        if (item.retryCount >= AppConstants.maxRetryAttempts) {
          // Max retries reached, remove from queue
          await box.delete(item.id);
          continue;
        }

        final success = await _uploadItem(item);
        if (success) {
          await box.delete(item.id);
        } else {
          // Increment retry count
          final updated = item.copyWith(retryCount: item.retryCount + 1);
          await box.put(item.id, updated.toMap());
        }
      }

      _updateStatus(SyncStatus.idle);
    } catch (e) {
      _updateStatus(SyncStatus.error);
      print('Sync error: $e');
    }
  }

  /// Upload a single item
  Future<bool> _uploadItem(UploadQueueItem item) async {
    try {
      // TODO: Implement actual upload logic based on mode
      // For Mode 2: Upload to Firestore
      // For Mode 3: Upload to Firestore + Firebase Storage
      
      // Simulate upload for now
      await Future.delayed(const Duration(milliseconds: 500));
      
      return true;
    } catch (e) {
      print('Upload error for item ${item.id}: $e');
      return false;
    }
  }

  /// Get queue size
  Future<int> getQueueSize() async {
    final box = await Hive.openBox(AppConstants.uploadQueueBox);
    return box.length;
  }

  /// Clear queue
  Future<void> clearQueue() async {
    final box = await Hive.openBox(AppConstants.uploadQueueBox);
    await box.clear();
  }

  /// Get pending items
  Future<List<UploadQueueItem>> getPendingItems() async {
    final box = await Hive.openBox(AppConstants.uploadQueueBox);
    return box.values.map((map) => UploadQueueItem.fromMap(map)).toList();
  }

  /// Retry specific item
  Future<void> retryItem(String itemId) async {
    final box = await Hive.openBox(AppConstants.uploadQueueBox);
    final map = await box.get(itemId);
    if (map != null) {
      final item = UploadQueueItem.fromMap(map);
      final updated = item.copyWith(retryCount: 0);
      await box.put(itemId, updated.toMap());
      await processQueue();
    }
  }

  /// Remove item from queue
  Future<void> removeItem(String itemId) async {
    final box = await Hive.openBox(AppConstants.uploadQueueBox);
    await box.delete(itemId);
  }

  void _updateStatus(SyncStatus newStatus) {
    _status = newStatus;
    _statusController.add(newStatus);
  }

  void dispose() {
    _syncTimer?.cancel();
    _statusController.close();
  }
}

/// Provider for sync queue service
final syncQueueServiceProvider = Provider<SyncQueueService>((ref) {
  return SyncQueueService.instance;
});

/// Provider for sync status stream
final syncStatusProvider = StreamProvider<SyncStatus>((ref) {
  return ref.watch(syncQueueServiceProvider).statusStream;
});

/// Provider for queue size
final queueSizeProvider = FutureProvider<int>((ref) async {
  return await ref.watch(syncQueueServiceProvider).getQueueSize();
});
