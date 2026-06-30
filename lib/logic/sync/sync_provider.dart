import 'package:flutter/material.dart';

import '../../data/repositories/sync_repository.dart';

class SyncProvider extends ChangeNotifier {
  final SyncRepository syncRepository;

  SyncProvider({
    required this.syncRepository,
  });

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isSyncing = false;
  bool get isSyncing => _isSyncing;

  int _pendingCount = 0;
  int get pendingCount => _pendingCount;

  int _failedCount = 0;
  int get failedCount => _failedCount;

  double _syncProgress = 0;
  double get syncProgress => _syncProgress;

  DateTime? _lastSyncTime;
  DateTime? get lastSyncTime => _lastSyncTime;

  String _syncStatus = 'Idle';
  String get syncStatus => _syncStatus;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // ==========================
  // Initialize
  // ==========================

  Future<void> initialize() async {
    await loadSyncInfo();
  }

  // ==========================
  // Load Sync Information
  // ==========================

  Future<void> loadSyncInfo() async {
    try {
      _setLoading(true);

      _pendingCount =
          await syncRepository.getPendingSyncCount();

      _failedCount =
          await syncRepository.getFailedSyncCount();

      _lastSyncTime =
          await syncRepository.getLastSyncTime();

      _syncStatus =
          await syncRepository.getSyncStatus();

      _syncProgress =
          await syncRepository.getSyncProgress();

      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Sync All
  // ==========================

  Future<bool> syncAll() async {
    try {
      _isSyncing = true;
      _syncStatus = 'Syncing';

      notifyListeners();

      await syncRepository.syncAll();

      await loadSyncInfo();

      _syncStatus = 'Completed';

      notifyListeners();

      return true;
    } catch (e) {
      _syncStatus = 'Failed';
      _errorMessage = e.toString();

      notifyListeners();

      return false;
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }

  // ==========================
  // Sync Pending
  // ==========================

  Future<void> syncPending() async {
    try {
      _isSyncing = true;

      notifyListeners();

      await syncRepository.syncPending();

      await loadSyncInfo();
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }

  // ==========================
  // Force Sync
  // ==========================

  Future<void> forceSync() async {
    try {
      _isSyncing = true;

      notifyListeners();

      await syncRepository.forceSync();

      await loadSyncInfo();
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }

  // ==========================
  // Retry Failed Sync
  // ==========================

  Future<void> retryFailedSyncs() async {
    try {
      _isSyncing = true;

      notifyListeners();

      await syncRepository.retryFailedSyncs();

      await loadSyncInfo();
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }

  // ==========================
  // Clear Queue
  // ==========================

  Future<void> clearQueue() async {
    await syncRepository.clearSyncQueue();

    await loadSyncInfo();
  }

  // ==========================
  // QR Sync
  // ==========================

  Future<void> syncQrData() async {
    await syncRepository.syncQrData();

    await loadSyncInfo();
  }

  // ==========================
  // File Sync
  // ==========================

  Future<void> syncFiles() async {
    await syncRepository.syncFiles();

    await loadSyncInfo();
  }

  // ==========================
  // Device Sync
  // ==========================

  Future<void> syncDevices() async {
    await syncRepository.syncUserDevices();

    await loadSyncInfo();
  }

  // ==========================
  // Statistics
  // ==========================

  bool get hasPendingSync =>
      _pendingCount > 0;

  bool get hasFailedSync =>
      _failedCount > 0;

  bool get isUpToDate =>
      _pendingCount == 0 &&
      _failedCount == 0;

  // ==========================
  // Helpers
  // ==========================

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}