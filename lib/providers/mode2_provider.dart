import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants.dart';
import '../../data/models/qr_item_model.dart';
import '../../data/repositories/mode2_repository.dart';
import '../../services/qr_generator_service.dart';
import 'auth_provider.dart';

enum Mode2Status { initial, loading, success, error }

class Mode2State {
  final Mode2Status status;
  final List<QrItemModel> qrItems;
  final List<QrItemModel> favoriteItems;
  final int totalStorageUsed;
  final int storageLimit;
  final String? errorMessage;

  const Mode2State({
    this.status = Mode2Status.initial,
    this.qrItems = const [],
    this.favoriteItems = const [],
    this.totalStorageUsed = 0,
    this.storageLimit = AppConstants.mode2FreeLimit,
    this.errorMessage,
  });

  double get usagePercent => storageLimit > 0 ? totalStorageUsed / storageLimit : 0;
  bool get isStorageLimitReached => totalStorageUsed >= storageLimit;

  Mode2State copyWith({
    Mode2Status? status,
    List<QrItemModel>? qrItems,
    List<QrItemModel>? favoriteItems,
    int? totalStorageUsed,
    int? storageLimit,
    String? errorMessage,
  }) {
    return Mode2State(
      status: status ?? this.status,
      qrItems: qrItems ?? this.qrItems,
      favoriteItems: favoriteItems ?? this.favoriteItems,
      totalStorageUsed: totalStorageUsed ?? this.totalStorageUsed,
      storageLimit: storageLimit ?? this.storageLimit,
      errorMessage: errorMessage,
    );
  }
}

class Mode2Notifier extends StateNotifier<Mode2State> {
  Mode2Notifier(
    this._repository,
    this._qrGenerator,
  ) : super(const Mode2State());

  final Mode2Repository _repository;
  final QrGeneratorService _qrGenerator;

  Future<void> loadQrItems(String ownerId) async {
    state = state.copyWith(status: Mode2Status.loading);
    try {
      final items = await _repository.getAllQrItems(ownerId);
      final favorites = await _repository.getFavoriteQrItems(ownerId);
      final storageUsed = await _repository.getTotalStorageUsed(ownerId);

      state = state.copyWith(
        status: Mode2Status.success,
        qrItems: items,
        favoriteItems: favorites,
        totalStorageUsed: storageUsed,
      );
    } catch (e) {
      state = state.copyWith(
        status: Mode2Status.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<QrItemModel> createTextQr({
    required String ownerId,
    required String title,
    required String content,
    String? description,
  }) async {
    if (state.isStorageLimitReached) {
      throw Exception('Storage limit reached');
    }

    final qrData = _qrGenerator.generateSmartQrData(
      qrId: '', // Will be generated in repository
      ownerId: ownerId,
      content: content,
      mode: AppConstants.mode2,
      type: AppConstants.qrTypeText,
    );

    final item = await _repository.createTextLinkQr(
      ownerId: ownerId,
      title: title,
      content: qrData,
      description: description,
      metadata: {'originalContent': content},
    );

    await loadQrItems(ownerId);
    return item;
  }

  Future<QrItemModel> createLinkQr({
    required String ownerId,
    required String title,
    required String url,
    String? description,
  }) async {
    if (state.isStorageLimitReached) {
      throw Exception('Storage limit reached');
    }

    final qrData = _qrGenerator.generateSmartQrData(
      qrId: '', // Will be generated in repository
      ownerId: ownerId,
      content: url,
      mode: AppConstants.mode2,
      type: AppConstants.qrTypeLink,
    );

    final item = await _repository.createTextLinkQr(
      ownerId: ownerId,
      title: title,
      content: qrData,
      description: description,
      metadata: {'originalContent': url},
    );

    await loadQrItems(ownerId);
    return item;
  }

  Future<QrItemModel> updateQrContent(String id, String newContent) async {
    final item = await _repository.updateQrContent(id, newContent);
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

  Future<void> incrementScanCount(String qrId) async {
    await _repository.incrementScanCount(qrId);
  }

  Future<List<QrItemModel>> searchItems(String ownerId, String query) async {
    return await _repository.searchQrItems(ownerId, query);
  }
}

final mode2RepositoryProvider = Provider<Mode2Repository>((ref) {
  return Mode2Repository();
});

final mode2QrGeneratorProvider = Provider<QrGeneratorService>((ref) {
  return QrGeneratorService.instance;
});

final mode2Provider = StateNotifierProvider<Mode2Notifier, Mode2State>((ref) {
  return Mode2Notifier(
    ref.watch(mode2RepositoryProvider),
    ref.watch(mode2QrGeneratorProvider),
  );
});
