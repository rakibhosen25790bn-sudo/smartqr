import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants.dart';
import '../../data/models/qr_item_model.dart';
import '../../data/repositories/mode1_repository.dart';
import '../../services/file_handler_service.dart';
import '../../services/qr_generator_service.dart';
import 'auth_provider.dart';

enum Mode1Status { initial, loading, success, error }

class Mode1State {
  final Mode1Status status;
  final List<QrItemModel> qrItems;
  final List<QrItemModel> favoriteItems;
  final List<QrItemModel> recentItems;
  final List<QrItemModel> trashItems;
  final int totalStorageUsed;
  final String? errorMessage;

  const Mode1State({
    this.status = Mode1Status.initial,
    this.qrItems = const [],
    this.favoriteItems = const [],
    this.recentItems = const [],
    this.trashItems = const [],
    this.totalStorageUsed = 0,
    this.errorMessage,
  });

  Mode1State copyWith({
    Mode1Status? status,
    List<QrItemModel>? qrItems,
    List<QrItemModel>? favoriteItems,
    List<QrItemModel>? recentItems,
    List<QrItemModel>? trashItems,
    int? totalStorageUsed,
    String? errorMessage,
  }) {
    return Mode1State(
      status: status ?? this.status,
      qrItems: qrItems ?? this.qrItems,
      favoriteItems: favoriteItems ?? this.favoriteItems,
      recentItems: recentItems ?? this.recentItems,
      trashItems: trashItems ?? this.trashItems,
      totalStorageUsed: totalStorageUsed ?? this.totalStorageUsed,
      errorMessage: errorMessage,
    );
  }
}

class Mode1Notifier extends StateNotifier<Mode1State> {
  Mode1Notifier(
    this._repository,
    this._fileHandler,
    this._qrGenerator,
  ) : super(const Mode1State()) {
    _repository.initialize();
  }

  final Mode1Repository _repository;
  final FileHandlerService _fileHandler;
  final QrGeneratorService _qrGenerator;

  Future<void> loadQrItems(String ownerId) async {
    state = state.copyWith(status: Mode1Status.loading);
    try {
      final items = await _repository.getAllQrItems(ownerId);
      final favorites = await _repository.getFavoriteQrItems(ownerId);
      final recent = await _repository.getRecentQrItems(ownerId);
      final trash = await _repository.getTrashQrItems(ownerId);
      final storageUsed = await _repository.getTotalStorageUsed(ownerId);

      state = state.copyWith(
        status: Mode1Status.success,
        qrItems: items,
        favoriteItems: favorites,
        recentItems: recent,
        trashItems: trash,
        totalStorageUsed: storageUsed,
      );
    } catch (e) {
      state = state.copyWith(
        status: Mode1Status.error,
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
    final qrData = _qrGenerator.generateSmartQrData(
      qrId: '', // Will be generated in repository
      ownerId: ownerId,
      content: content,
      mode: AppConstants.mode1,
      type: AppConstants.qrTypeText,
    );

    final item = await _repository.createQrItem(
      ownerId: ownerId,
      title: title,
      contentType: QrContentType.text,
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
    final qrData = _qrGenerator.generateSmartQrData(
      qrId: '', // Will be generated in repository
      ownerId: ownerId,
      content: url,
      mode: AppConstants.mode1,
      type: AppConstants.qrTypeLink,
    );

    final item = await _repository.createQrItem(
      ownerId: ownerId,
      title: title,
      contentType: QrContentType.link,
      content: qrData,
      description: description,
      metadata: {'originalContent': url},
    );

    await loadQrItems(ownerId);
    return item;
  }

  Future<QrItemModel> createFileQr({
    required String ownerId,
    required String title,
    required File sourceFile,
    required String fileType,
    String? description,
  }) async {
    final localPath = await _fileHandler.copyFileToMode1Storage(sourceFile);
    final fileSize = await _fileHandler.getFileSize(localPath);

    final qrData = _qrGenerator.generateSmartQrData(
      qrId: '', // Will be generated in repository
      ownerId: ownerId,
      content: localPath,
      mode: AppConstants.mode1,
      type: AppConstants.qrTypeFile,
    );

    final item = await _repository.createQrItem(
      ownerId: ownerId,
      title: title,
      contentType: QrContentType.file,
      content: qrData,
      localPath: localPath,
      fileSize: fileSize,
      description: description,
      metadata: {
        'fileType': fileType,
        'originalFileName': sourceFile.path.split('/').last,
      },
    );

    await loadQrItems(ownerId);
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

  Future<void> emptyTrash(String ownerId) async {
    await _repository.emptyTrash(ownerId);
    await loadQrItems(ownerId);
  }

  Future<List<QrItemModel>> searchItems(String ownerId, String query) async {
    return await _repository.searchQrItems(ownerId, query);
  }
}

final mode1RepositoryProvider = Provider<Mode1Repository>((ref) {
  return Mode1Repository(ref.watch(storageServiceProvider));
});

final mode1FileHandlerProvider = Provider<FileHandlerService>((ref) {
  return FileHandlerService.instance;
});

final mode1QrGeneratorProvider = Provider<QrGeneratorService>((ref) {
  return QrGeneratorService.instance;
});

final mode1Provider = StateNotifierProvider<Mode1Notifier, Mode1State>((ref) {
  return Mode1Notifier(
    ref.watch(mode1RepositoryProvider),
    ref.watch(mode1FileHandlerProvider),
    ref.watch(mode1QrGeneratorProvider),
  );
});
