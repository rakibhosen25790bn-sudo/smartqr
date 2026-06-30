import 'package:hive_flutter/hive_flutter.dart';

import '../core/constants.dart';
import '../data/models/qr_item_model.dart';
import 'connectivity_service.dart';
import 'storage_service.dart';
import 'upload_service.dart';

class SyncService {
  SyncService._();
  static final SyncService instance = SyncService._();

  Box? _localBox;

  Future<void> initialize() async {
    _localBox = await Hive.openBox(AppConstants.qrBoxName);
    ConnectivityService.instance.onConnectivityChanged.listen((online) {
      if (online) syncPendingChanges();
    });
  }

  Future<void> saveLocalQrItem(QrItemModel item) async {
    await _localBox!.put(item.id, item.toMap());
  }

  List<QrItemModel> getLocalQrItemsByMode(int mode) {
    if (_localBox == null) return [];
    return _localBox!.values
        .map((e) => QrItemModel.fromMap(Map<String, dynamic>.from(e)))
        .where((item) => item.mode == mode && !item.isDeleted)
        .toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  Future<void> syncPendingChanges() async {
    if (!ConnectivityService.instance.isOnline) return;

    final pendingUploads = UploadService.instance.getPendingItems();
    for (final upload in pendingUploads) {
      await UploadService.instance.retryUpload(upload.id);
    }
  }

  Future<void> syncFromCloud(String userId, int mode) async {
    if (!ConnectivityService.instance.isOnline) return;
    final items = await StorageService.instance.getQrItemsByMode(userId, mode);
    for (final item in items) {
      await _localBox!.put(item.id, item.toMap());
    }
  }
}
