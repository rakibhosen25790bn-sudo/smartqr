import 'package:flutter/material.dart';

import '../../data/models/qr_item_model.dart';
import '../../data/repositories/qr_repository.dart';

class QrProvider extends ChangeNotifier {
  final QrRepository qrRepository;

  QrProvider({
    required this.qrRepository,
  });

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  List<QrItemModel> _qrs = [];

  List<QrItemModel> get qrs =>
      List.unmodifiable(_qrs);

  List<QrItemModel> _favorites = [];

  List<QrItemModel> get favorites =>
      List.unmodifiable(_favorites);

  List<QrItemModel> _trash = [];

  List<QrItemModel> get trash =>
      List.unmodifiable(_trash);

  String? _errorMessage;

  String? get errorMessage =>
      _errorMessage;

  // ==========================
  // Initialize
  // ==========================

  Future<void> initialize() async {
    await loadQrs();
    await loadFavorites();
    await loadTrash();
  }

  // ==========================
  // Load All QRs
  // ==========================

  Future<void> loadQrs() async {
    try {
      _setLoading(true);

      _qrs =
          await qrRepository.getAllQrs();

      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Create QR
  // ==========================

  Future<bool> createQr(
    QrItemModel qr,
  ) async {
    try {
      _setLoading(true);

      await qrRepository.createQr(qr);

      await loadQrs();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Update QR
  // ==========================

  Future<bool> updateQr(
    QrItemModel qr,
  ) async {
    try {
      _setLoading(true);

      await qrRepository.updateQr(qr);

      await loadQrs();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Delete QR
  // ==========================

  Future<void> deleteQr(
    String qrId,
  ) async {
    try {
      _setLoading(true);

      await qrRepository.deleteQr(qrId);

      await loadQrs();
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Move To Trash
  // ==========================

  Future<void> moveToTrash(
    String qrId,
  ) async {
    try {
      _setLoading(true);

      await qrRepository.moveToTrash(
        qrId,
      );

      await loadQrs();
      await loadTrash();
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Restore QR
  // ==========================

  Future<void> restoreQr(
    String qrId,
  ) async {
    try {
      _setLoading(true);

      await qrRepository.restoreQr(
        qrId,
      );

      await loadQrs();
      await loadTrash();
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Favorites
  // ==========================

  Future<void> loadFavorites() async {
    _favorites =
        await qrRepository.getFavorites();

    notifyListeners();
  }

  Future<void> toggleFavorite(
    String qrId,
  ) async {
    await qrRepository.toggleFavorite(
      qrId,
    );

    await loadFavorites();
    await loadQrs();
  }

  // ==========================
  // Trash
  // ==========================

  Future<void> loadTrash() async {
    _trash =
        await qrRepository.getTrash();

    notifyListeners();
  }

  Future<void> clearTrash() async {
    await qrRepository.clearTrash();

    await loadTrash();
  }

  // ==========================
  // Search
  // ==========================

  Future<List<QrItemModel>> search(
    String query,
  ) async {
    return qrRepository.searchQrs(
      query,
    );
  }

  // ==========================
  // Scan Count
  // ==========================

  Future<void> incrementScanCount(
    String qrId,
  ) async {
    await qrRepository
        .incrementScanCount(qrId);
  }

  // ==========================
  // Sync
  // ==========================

  Future<List<QrItemModel>>
      getPendingSyncQrs() async {
    return qrRepository
        .getPendingSyncQrs();
  }

  // ==========================
  // Statistics
  // ==========================

  int get totalQrCount =>
      _qrs.length;

  int get favoriteCount =>
      _favorites.length;

  int get trashCount =>
      _trash.length;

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