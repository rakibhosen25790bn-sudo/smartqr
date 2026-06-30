import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../core/constants.dart';
import '../data/models/qr_item_model.dart';
import '../data/models/subscription_model.dart';
import 'connectivity_service.dart';
import 'encryption_service.dart';

class StorageService {
  StorageService._();
  static final StorageService instance = StorageService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final _uuid = const Uuid();

  Future<String> getMode1StoragePath({bool useSdCard = false}) async {
    if (useSdCard) {
      final dir = await getExternalStorageDirectory();
      return p.join(dir!.path, 'smartqr_mode1');
    }
    final dir = await getApplicationDocumentsDirectory();
    return p.join(dir.path, 'smartqr_mode1');
  }

  Future<Directory> ensureMode1Directory({bool useSdCard = false}) async {
    final path = await getMode1StoragePath(useSdCard: useSdCard);
    final dir = Directory(path);
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<File> copyToMode1Storage(
    File source, {
    bool useSdCard = false,
    bool encrypt = true,
  }) async {
    final dir = await ensureMode1Directory(useSdCard: useSdCard);
    final fileName = '${_uuid.v4()}${p.extension(source.path)}';
    final destPath = p.join(dir.path, fileName);

    if (encrypt) {
      await EncryptionService.instance.encryptFile(source, File(destPath));
    } else {
      await source.copy(destPath);
    }
    return File(destPath);
  }

  Future<StorageQuotaModel> getStorageQuota(String userId, int mode) async {
    final doc = await _firestore.collection('users').doc(userId).get();
    if (!doc.exists) {
      return StorageQuotaModel(
        mode: mode,
        usedBytes: 0,
        limitBytes: _defaultLimit(mode),
      );
    }
    final data = doc.data()!;
    switch (mode) {
      case AppConstants.mode1:
        return StorageQuotaModel(
          mode: mode,
          usedBytes: data['mode1StorageUsed'] as int? ?? 0,
          limitBytes: 0,
        );
      case AppConstants.mode2:
        return StorageQuotaModel(
          mode: mode,
          usedBytes: data['mode2StorageUsed'] as int? ?? 0,
          limitBytes:
              data['mode2StorageLimit'] as int? ?? AppConstants.mode2FreeLimit,
        );
      case AppConstants.mode3:
        return StorageQuotaModel(
          mode: mode,
          usedBytes: data['mode3StorageUsed'] as int? ?? 0,
          limitBytes:
              data['mode3StorageLimit'] as int? ?? AppConstants.mode3InitialLimit,
        );
      default:
        return StorageQuotaModel(mode: mode, usedBytes: 0, limitBytes: 0);
    }
  }

  int _defaultLimit(int mode) {
    switch (mode) {
      case AppConstants.mode2:
        return AppConstants.mode2FreeLimit;
      case AppConstants.mode3:
        return AppConstants.mode3InitialLimit;
      default:
        return 0;
    }
  }

  Future<bool> canUpload(String userId, int mode, int fileSize) async {
    if (mode == AppConstants.mode1) return true;
    final quota = await getStorageQuota(userId, mode);
    return quota.canUpload(fileSize);
  }

  Future<void> updateStorageUsed(
    String userId,
    int mode,
    int deltaBytes,
  ) async {
    final field = switch (mode) {
      AppConstants.mode1 => 'mode1StorageUsed',
      AppConstants.mode2 => 'mode2StorageUsed',
      AppConstants.mode3 => 'mode3StorageUsed',
      _ => throw ArgumentError('Invalid mode'),
    };
    await _firestore.collection('users').doc(userId).update({
      field: FieldValue.increment(deltaBytes),
    });
  }

  Future<String> uploadToCloud({
    required String userId,
    required File file,
    required int mode,
    required String qrItemId,
    void Function(double progress)? onProgress,
  }) async {
    if (!ConnectivityService.instance.isOnline) {
      throw Exception('No internet connection');
    }

    final canUploadFile = await canUpload(userId, mode, await file.length());
    if (!canUploadFile) {
      throw Exception('Storage limit reached');
    }

    final ref = _storage.ref().child('users/$userId/mode$mode/$qrItemId/${p.basename(file.path)}');
    final uploadTask = ref.putFile(file);

    uploadTask.snapshotEvents.listen((snapshot) {
      if (onProgress != null && snapshot.totalBytes > 0) {
        onProgress(snapshot.bytesTransferred / snapshot.totalBytes);
      }
    });

    await uploadTask;
    final downloadUrl = await ref.getDownloadURL();
    await updateStorageUsed(userId, mode, await file.length());
    return downloadUrl;
  }

  Future<void> deleteCloudFile(String cloudPath) async {
    try {
      await _storage.refFromURL(cloudPath).delete();
    } catch (_) {}
  }

  Future<List<QrItemModel>> getQrItemsByMode(String userId, int mode) async {
    final snapshot = await _firestore
        .collection('users')
        .doc(userId)
        .collection('qr_items')
        .where('mode', isEqualTo: mode)
        .where('isDeleted', isEqualTo: false)
        .orderBy('updatedAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => QrItemModel.fromMap({...doc.data(), 'id': doc.id}))
        .toList();
  }

  Future<void> saveQrItem(QrItemModel item) async {
    await _firestore
        .collection('users')
        .doc(item.ownerId)
        .collection('qr_items')
        .doc(item.id)
        .set(item.toMap());
  }

  Future<void> deleteQrItem(QrItemModel item) async {
    await _firestore
        .collection('users')
        .doc(item.ownerId)
        .collection('qr_items')
        .doc(item.id)
        .update({'isDeleted': true, 'updatedAt': DateTime.now().toIso8601String()});

    if (item.cloudPath != null) {
      await deleteCloudFile(item.cloudPath!);
    }
    if (item.mode > AppConstants.mode1) {
      await updateStorageUsed(item.ownerId, item.mode, -item.fileSize);
    }
  }
}
