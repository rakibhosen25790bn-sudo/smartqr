abstract class StorageRepository {
  // ==========================
  // Storage Information
  // ==========================

  Future<int> getUsedStorage();

  Future<int> getAvailableStorage();

  Future<int> getTotalStorage();

  Future<double> getStorageUsagePercent();

  Future<bool> hasEnoughSpace(
    int requiredBytes,
  );

  // ==========================
  // File Upload
  // ==========================

  Future<String> uploadFile({
    required String filePath,
    required int mode,
  });

  Future<void> uploadMultipleFiles({
    required List<String> filePaths,
    required int mode,
  });

  // ==========================
  // File Download
  // ==========================

  Future<String?> downloadFile(
    String fileId,
  );

  // ==========================
  // File Delete
  // ==========================

  Future<void> deleteFile(
    String fileId,
  );

  Future<void> deleteMultipleFiles(
    List<String> fileIds,
  );

  // ==========================
  // Favorites
  // ==========================

  Future<void> addToFavorites(
    String fileId,
  );

  Future<void> removeFromFavorites(
    String fileId,
  );

  // ==========================
  // Trash
  // ==========================

  Future<void> moveToTrash(
    String fileId,
  );

  Future<void> restoreFromTrash(
    String fileId,
  );

  Future<void> clearTrash();

  // ==========================
  // Search
  // ==========================

  Future<List<String>> searchFiles(
    String query,
  );

  // ==========================
  // Storage Limits
  // ==========================

  Future<int> getStorageLimit(
    int mode,
  );

  Future<bool> canUpload(
    int fileSize,
    int mode,
  );

  // ==========================
  // Sync
  // ==========================

  Future<int> getPendingUploadsCount();

  Future<int> getFailedUploadsCount();

  Future<void> retryFailedUploads();

  // ==========================
  // Statistics
  // ==========================

  Future<int> getTotalFiles();

  Future<int> getFavoriteFilesCount();

  Future<int> getTrashFilesCount();
}