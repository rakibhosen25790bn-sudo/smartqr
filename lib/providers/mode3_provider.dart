import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants.dart';
import '../../data/models/qr_item_model.dart';
import '../../data/repositories/mode3_repository.dart';
import '../../services/qr_generator_service.dart';
import 'auth_provider.dart';

enum Mode3Status { initial, loading, success, error }

class Mode3State {
  final Mode3Status status;
  final List<QrItemModel> qrItems;
  final List<QrItemModel> favoriteItems;
  final int totalStorageUsed;
  final int storageLimit;
  final String? errorMessage;

  const Mode3State({
    this.status = Mode3Status.initial,
    this.qrItems = const [],
    this.favoriteItems = const [],
    this.totalStorageUsed = 0,
    this.storageLimit = AppConstants.mode3InitialLimit,
    this.errorMessage,
  });

  double get usagePercent => storageLimit > 0 ? totalStorageUsed / storageLimit : 0;
  bool get isStorageLimitReached => totalStorageUsed >= storageLimit;

  Mode3State copyWith({
    Mode3Status? status,
    List<QrItemModel>? qrItems,
    List<QrItemModel>? favoriteItems,
    int? totalStorageUsed,
    int? storageLimit,
    String? errorMessage,
  }) {
    return Mode3State(
      status: status ?? this.status,
      qrItems: qrItems ?? this.qrItems,
      favoriteItems: favoriteItems ?? this.favoriteItems,
      totalStorageUsed: totalStorageUsed ?? this.totalStorageUsed,
      storageLimit: storageLimit ?? this.storageLimit,
      errorMessage: errorMessage,
    );
  }
}

class Mode3Notifier extends StateNotifier<Mode3State> {
  Mode3Notifier(
    this._repository,
    this._qrGenerator,
  ) : super(const Mode3State());

  final Mode3Repository _repository;
  final QrGeneratorService _qrGenerator;

  Future<void> loadQrItems(String ownerId) async {
    state = state.copyWith(status: Mode3Status.loading);
    try {
      final items = await _repository.getAllQrItems(ownerId);
      final storageUsed = await _repository.getTotalStorageUsed(ownerId);

      state = state.copyWith(
        status: Mode3Status.success,
        qrItems: items,
        totalStorageUsed: storageUsed,
      );
    } catch (e) {
      state = state.copyWith(
        status: Mode3Status.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<QrItemModel> createBusinessQr({
    required String ownerId,
    required String title,
    required QrContentType contentType,
    required String content,
    String? localPath,
    String? cloudPath,
    int fileSize = 0,
    String? description,
    Map<String, dynamic>? metadata,
    DateTime? expiryDate,
    bool passwordProtected = false,
    String? password,
  }) async {
    if (state.isStorageLimitReached) {
      throw Exception('Storage limit reached');
    }

    final qrData = _qrGenerator.generateSmartQrData(
      qrId: '', // Will be generated in repository
      ownerId: ownerId,
      content: content,
      mode: AppConstants.mode3,
      type: contentType.name,
    );

    final item = await _repository.createBusinessQr(
      ownerId: ownerId,
      title: title,
      contentType: contentType,
      content: qrData,
      localPath: localPath,
      cloudPath: cloudPath,
      fileSize: fileSize,
      description: description,
      metadata: {
        ...?metadata,
        'originalContent': content,
      },
      expiryDate: expiryDate,
      passwordProtected: passwordProtected,
      password: password,
    );

    await loadQrItems(ownerId);
    return item;
  }

  Future<QrItemModel> updateQrContent(String id, String newContent) async {
    final item = await _repository.updateQrContent(id, newContent);
    return item;
  }

  Future<QrItemModel> updateMetadata(String id, Map<String, dynamic> metadata) async {
    final item = await _repository.updateMetadata(id, metadata);
    return item;
  }

  Future<void> toggleFavorite(String id, String ownerId) async {
    await _repository.toggleFavorite(id);
    await loadQrItems(ownerId);
  }

  Future<void> moveToTrash(String id, String ownerId) async {
    await _repository.moveToTrash(id);
    await loadQrItems(ownerId);
  }

  Future<void> restoreFromTrash(String id, String ownerId) async {
    await _repository.restoreFromTrash(id);
    await loadQrItems(ownerId);
  }

  Future<void> permanentDelete(String id, String ownerId) async {
    await _repository.permanentDelete(id);
    await loadQrItems(ownerId);
  }

  Future<Map<String, dynamic>> getAnalytics(String qrId) async {
    return await _repository.getAnalytics(qrId);
  }

  Future<void> recordScan({
    required String qrId,
    String? country,
    String? deviceType,
  }) async {
    await _repository.recordScan(qrId: qrId, country: country, deviceType: deviceType);
  }

  Future<List<QrItemModel>> searchItems(String ownerId, String query) async {
    return await _repository.searchQrItems(ownerId, query);
  }
}

final mode3RepositoryProvider = Provider<Mode3Repository>((ref) {
  return Mode3Repository();
});

final mode3QrGeneratorProvider = Provider<QrGeneratorService>((ref) {
  return QrGeneratorService.instance;
});

final mode3Provider = StateNotifierProvider<Mode3Notifier, Mode3State>((ref) {
  return Mode3Notifier(
    ref.watch(mode3RepositoryProvider),
    ref.watch(mode3QrGeneratorProvider),
  );
});
