import '../models/qr_item_model.dart';

abstract class QrRepository {
  /// Create QR
  Future<void> createQr(
    QrItemModel qr,
  );

  /// Update QR
  Future<void> updateQr(
    QrItemModel qr,
  );

  /// Delete QR
  Future<void> deleteQr(
    String qrId,
  );

  /// Soft Delete (Trash)
  Future<void> moveToTrash(
    String qrId,
  );

  /// Restore QR
  Future<void> restoreQr(
    String qrId,
  );

  /// Get QR By Id
  Future<QrItemModel?> getQrById(
    String qrId,
  );

  /// Get All QRs
  Future<List<QrItemModel>> getAllQrs();

  /// Get Favorite QRs
  Future<List<QrItemModel>> getFavorites();

  /// Get Trash QRs
  Future<List<QrItemModel>> getTrash();

  /// Search QRs
  Future<List<QrItemModel>> searchQrs(
    String query,
  );

  /// Toggle Favorite
  Future<void> toggleFavorite(
    String qrId,
  );

  /// Increment Scan Count
  Future<void> incrementScanCount(
    String qrId,
  );

  /// Get Recent QRs
  Future<List<QrItemModel>> getRecentQrs({
    int limit = 20,
  });

  /// Sync Pending QRs
  Future<List<QrItemModel>> getPendingSyncQrs();

  /// Update Sync Status
  Future<void> updateSyncStatus({
    required String qrId,
    required QrSyncStatus status,
  });

  /// Clear Trash
  Future<void> clearTrash();

  /// Total QR Count
  Future<int> getTotalQrCount();
}