abstract class SyncRepository {
  // ==========================
  // Main Sync
  // ==========================

  Future<void> syncAll();

  Future<void> syncPending();

  Future<void> forceSync();

  // ==========================
  // Upload Queue
  // ==========================

  Future<int> getPendingSyncCount();

  Future<int> getFailedSyncCount();

  Future<void> retryFailedSyncs();

  Future<void> clearSyncQueue();

  // ==========================
  // QR Sync
  // ==========================

  Future<void> syncQrData();

  Future<void> syncQrById(
    String qrId,
  );

  // ==========================
  // File Sync
  // ==========================

  Future<void> syncFiles();

  Future<void> syncFileById(
    String fileId,
  );

  // ==========================
  // Conflict Resolution
  // ==========================

  Future<void> resolveConflict({
    required String itemId,
    required DateTime localUpdatedAt,
    required DateTime remoteUpdatedAt,
  });

  // ==========================
  // Sync Information
  // ==========================

  Future<DateTime?> getLastSyncTime();

  Future<bool> isSyncRunning();

  Future<bool> hasPendingSync();

  // ==========================
  // Status
  // ==========================

  Future<String> getSyncStatus();

  Future<double> getSyncProgress();

  // ==========================
  // Device Sync
  // ==========================

  Future<void> syncUserDevices();

  Future<int> getConnectedDevicesCount();
}