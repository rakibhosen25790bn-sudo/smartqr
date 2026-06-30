import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants.dart';
import '../models/qr_item_model.dart';
import '../services/storage_service.dart';

@injectable
class Mode1Repository {
  Mode1Repository(this._storageService);

  final StorageService _storageService;
  late final Box<QrItemModel> _qrBox;
  final Uuid _uuid = const Uuid();

  Future<void> initialize() async {
    if (!Hive.isBoxOpen(AppConstants.qrBoxName)) {
      _qrBox = await Hive.openBox<QrItemModel>(AppConstants.qrBoxName);
    } else {
      _qrBox = Hive.box<QrItemModel>(AppConstants.qrBoxName);
    }
  }

  Future<QrItemModel> createQrItem({
    required String ownerId,
    required String title,
    required QrContentType contentType,
    required String content,
    String? localPath,
    int fileSize = 0,
    String? description,
    Map<String, dynamic>? metadata,
  }) async {
    final now = DateTime.now();
    final qrId = _uuid.v4();
    final item = QrItemModel(
      id: _uuid.v4(),
      qrId: qrId,
      ownerId: ownerId,
      title: title,
      contentType: contentType,
      content: content,
      localPath: localPath,
      fileSize: fileSize,
      mode: AppConstants.mode1,
      createdAt: now,
      updatedAt: now,
      isFavorite: false,
      isDeleted: false,
      syncStatus: SyncStatus.synced,
      description: description,
      metadata: metadata,
    );

    await _qrBox.put(item.id, item);
    return item;
  }

  Future<QrItemModel?> getQrItem(String id) async {
    return _qrBox.get(id);
  }

  Future<QrItemModel?> getQrItemByQrId(String qrId) async {
    return _qrBox.values.firstWhere(
      (item) => item.qrId == qrId && !item.isDeleted,
      orElse: () => null as QrItemModel,
    );
  }

  Future<List<QrItemModel>> getAllQrItems(String ownerId) async {
    return _qrBox.values
        .where((item) => item.ownerId == ownerId && !item.isDeleted)
        .toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  Future<List<QrItemModel>> getFavoriteQrItems(String ownerId) async {
    return _qrBox.values
        .where((item) =>
            item.ownerId == ownerId && item.isFavorite && !item.isDeleted)
        .toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  Future<List<QrItemModel>> getRecentQrItems(String ownerId) async {
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));
    return _qrBox.values
        .where((item) =>
            item.ownerId == ownerId &&
            item.updatedAt.isAfter(weekAgo) &&
            !item.isDeleted)
        .toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  Future<List<QrItemModel>> getTrashQrItems(String ownerId) async {
    return _qrBox.values
        .where((item) => item.ownerId == ownerId && item.isDeleted)
        .toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  Future<QrItemModel> updateQrItem(QrItemModel item) async {
    final updated = item.copyWith(updatedAt: DateTime.now());
    await _qrBox.put(updated.id, updated);
    return updated;
  }

  Future<QrItemModel> toggleFavorite(String id) async {
    final item = _qrBox.get(id);
    if (item == null) throw Exception('Item not found');
    final updated = item.copyWith(
      isFavorite: !item.isFavorite,
      updatedAt: DateTime.now(),
    );
    await _qrBox.put(id, updated);
    return updated;
  }

  Future<QrItemModel> moveToTrash(String id) async {
    final item = _qrBox.get(id);
    if (item == null) throw Exception('Item not found');
    final updated = item.copyWith(
      isDeleted: true,
      updatedAt: DateTime.now(),
    );
    await _qrBox.put(id, updated);
    return updated;
  }

  Future<QrItemModel> restoreFromTrash(String id) async {
    final item = _qrBox.get(id);
    if (item == null) throw Exception('Item not found');
    final updated = item.copyWith(
      isDeleted: false,
      updatedAt: DateTime.now(),
    );
    await _qrBox.put(id, updated);
    return updated;
  }

  Future<void> permanentDelete(String id) async {
    final item = _qrBox.get(id);
    if (item != null && item.localPath != null) {
      await _storageService.deleteFile(item.localPath!);
    }
    await _qrBox.delete(id);
  }

  Future<void> emptyTrash(String ownerId) async {
    final trashItems = await getTrashQrItems(ownerId);
    for (final item in trashItems) {
      await permanentDelete(item.id);
    }
  }

  Future<int> getTotalStorageUsed(String ownerId) async {
    final items = await getAllQrItems(ownerId);
    return items.fold<int>(0, (sum, item) => sum + item.fileSize);
  }

  Future<Map<QrContentType, int>> getStorageByType(String ownerId) async {
    final items = await getAllQrItems(ownerId);
    final storageByType = <QrContentType, int>{};
    for (final item in items) {
      storageByType[item.contentType] =
          (storageByType[item.contentType] ?? 0) + item.fileSize;
    }
    return storageByType;
  }

  Future<List<QrItemModel>> searchQrItems(
    String ownerId,
    String query,
  ) async {
    final items = await getAllQrItems(ownerId);
    final lowerQuery = query.toLowerCase();
    return items.where((item) {
      return item.title.toLowerCase().contains(lowerQuery) ||
          item.content.toLowerCase().contains(lowerQuery) ||
          (item.description?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }

  Future<void> clearAll() async {
    await _qrBox.clear();
  }
}
