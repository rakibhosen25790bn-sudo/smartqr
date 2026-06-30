import 'package:flutter/material.dart';

import '../../data/repositories/storage_repository.dart';

class StorageProvider extends ChangeNotifier {
  final StorageRepository storageRepository;

  StorageProvider({
    required this.storageRepository,
  });

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  int _usedStorage = 0;

  int get usedStorage => _usedStorage;

  int _totalStorage = 0;

  int get totalStorage => _totalStorage;

  double _usagePercent = 0;

  double get usagePercent => _usagePercent;

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  // ==========================
  // Initialize
  // ==========================

  Future<void> initialize() async {
    await refreshStorageInfo();
  }

  // ==========================
  // Refresh Storage
  // ==========================

  Future<void> refreshStorageInfo() async {
    try {
      _setLoading(true);

      _usedStorage =
          await storageRepository.getUsedStorage();

      _totalStorage =
          await storageRepository.getTotalStorage();

      _usagePercent =
          await storageRepository.getStorageUsagePercent();

      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Upload File
  // ==========================

  Future<bool> uploadFile({
    required String filePath,
    required int mode,
  }) async {
    try {
      _setLoading(true);

      await storageRepository.uploadFile(
        filePath: filePath,
        mode: mode,
      );

      await refreshStorageInfo();

      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Multiple Upload
  // ==========================

  Future<bool> uploadMultipleFiles({
    required List<String> filePaths,
    required int mode,
  }) async {
    try {
      _setLoading(true);

      await storageRepository.uploadMultipleFiles(
        filePaths: filePaths,
        mode: mode,
      );

      await refreshStorageInfo();

      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Delete File
  // ==========================

  Future<void> deleteFile(
    String fileId,
  ) async {
    try {
      _setLoading(true);

      await storageRepository.deleteFile(
        fileId,
      );

      await refreshStorageInfo();
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Trash
  // ==========================

  Future<void> moveToTrash(
    String fileId,
  ) async {
    await storageRepository.moveToTrash(
      fileId,
    );

    notifyListeners();
  }

  Future<void> restoreFromTrash(
    String fileId,
  ) async {
    await storageRepository.restoreFromTrash(
      fileId,
    );

    notifyListeners();
  }

  Future<void> clearTrash() async {
    await storageRepository.clearTrash();

    notifyListeners();
  }

  // ==========================
  // Favorites
  // ==========================

  Future<void> addToFavorites(
    String fileId,
  ) async {
    await storageRepository.addToFavorites(
      fileId,
    );

    notifyListeners();
  }

  Future<void> removeFromFavorites(
    String fileId,
  ) async {
    await storageRepository.removeFromFavorites(
      fileId,
    );

    notifyListeners();
  }

  // ==========================
  // Download
  // ==========================

  Future<String?> downloadFile(
    String fileId,
  ) async {
    return storageRepository.downloadFile(
      fileId,
    );
  }

  // ==========================
  // Retry Failed Uploads
  // ==========================

  Future<void> retryFailedUploads() async {
    await storageRepository
        .retryFailedUploads();

    notifyListeners();
  }

  // ==========================
  // Statistics
  // ==========================

  Future<int> getTotalFiles() async {
    return storageRepository.getTotalFiles();
  }

  Future<int> getFavoriteFilesCount() async {
    return storageRepository
        .getFavoriteFilesCount();
  }

  Future<int> getTrashFilesCount() async {
    return storageRepository
        .getTrashFilesCount();
  }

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