import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants.dart';
import '../models/qr_item_model.dart';

@injectable
class Mode3Repository {
  Mode3Repository(this._firestore, this._storage);

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;
  final Uuid _uuid = const Uuid();

  CollectionReference get _qrCollection =>
      _firestore.collection('mode3_qr');

  CollectionReference get _analyticsCollection =>
      _firestore.collection('mode3_analytics');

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
      cloudPath: cloudPath,
      fileSize: fileSize,
      mode: AppConstants.mode3,
      createdAt: now,
      updatedAt: now,
      isFavorite: false,
      isDeleted: false,
      syncStatus: SyncStatus.synced,
      description: description,
      metadata: {
        ...?metadata,
        'expiryDate': expiryDate?.toIso8601String(),
        'passwordProtected': passwordProtected,
        'hasPassword': password != null && password.isNotEmpty,
      },
    );

    await _qrCollection.doc(item.id).set(item.toMap());
    
    // Initialize analytics
    await _analyticsCollection.doc(qrId).set({
      'qrId': qrId,
      'ownerId': ownerId,
      'totalScans': 0,
      'todayScans': 0,
      'lastScanAt': null,
      'countryData': <String, int>{},
      'deviceData': <String, int>{},
      'createdAt': now.toIso8601String(),
    });

    return item;
  }

  Future<QrItemModel?> getQrItem(String id) async {
    final doc = await _qrCollection.doc(id).get();
    if (!doc.exists) return null;
    return QrItemModel.fromMap(doc.data() as Map<String, dynamic>);
  }

  Future<QrItemModel?> getQrItemByQrId(String qrId) async {
    final query = await _qrCollection
        .where('qrId', isEqualTo: qrId)
        .where('isDeleted', isEqualTo: false)
        .limit(1)
        .get();

    if (query.docs.isEmpty) return null;
    return QrItemModel.fromMap(query.docs.first.data());
  }

  Future<List<QrItemModel>> getAllQrItems(String ownerId) async {
    final query = await _qrCollection
        .where('ownerId', isEqualTo: ownerId)
        .where('isDeleted', isEqualTo: false)
        .orderBy('updatedAt', descending: true)
        .get();

    return query.docs
        .map((doc) => QrItemModel.fromMap(doc.data()))
        .toList();
  }

  Future<QrItemModel> updateQrItem(QrItemModel item) async {
    final updated = item.copyWith(updatedAt: DateTime.now());
    await _qrCollection.doc(updated.id).update(updated.toMap());
    return updated;
  }

  Future<QrItemModel> updateQrContent(
    String id,
    String newContent,
  ) async {
    final doc = await _qrCollection.doc(id).get();
    if (!doc.exists) throw Exception('Item not found');
    
    final item = QrItemModel.fromMap(doc.data() as Map<String, dynamic>);
    final updated = item.copyWith(
      content: newContent,
      updatedAt: DateTime.now(),
    );
    
    await _qrCollection.doc(id).update(updated.toMap());
    return updated;
  }

  Future<QrItemModel> updateMetadata(
    String id,
    Map<String, dynamic> metadata,
  ) async {
    final doc = await _qrCollection.doc(id).get();
    if (!doc.exists) throw Exception('Item not found');
    
    final item = QrItemModel.fromMap(doc.data() as Map<String, dynamic>);
    final updated = item.copyWith(
      metadata: {...?item.metadata, ...metadata},
      updatedAt: DateTime.now(),
    );
    
    await _qrCollection.doc(id).update(updated.toMap());
    return updated;
  }

  Future<QrItemModel> toggleFavorite(String id) async {
    final doc = await _qrCollection.doc(id).get();
    if (!doc.exists) throw Exception('Item not found');
    
    final item = QrItemModel.fromMap(doc.data() as Map<String, dynamic>);
    final updated = item.copyWith(
      isFavorite: !item.isFavorite,
      updatedAt: DateTime.now(),
    );
    
    await _qrCollection.doc(id).update(updated.toMap());
    return updated;
  }

  Future<QrItemModel> moveToTrash(String id) async {
    final doc = await _qrCollection.doc(id).get();
    if (!doc.exists) throw Exception('Item not found');
    
    final item = QrItemModel.fromMap(doc.data() as Map<String, dynamic>);
    final updated = item.copyWith(
      isDeleted: true,
      updatedAt: DateTime.now(),
    );
    
    await _qrCollection.doc(id).update(updated.toMap());
    return updated;
  }

  Future<QrItemModel> restoreFromTrash(String id) async {
    final doc = await _qrCollection.doc(id).get();
    if (!doc.exists) throw Exception('Item not found');
    
    final item = QrItemModel.fromMap(doc.data() as Map<String, dynamic>);
    final updated = item.copyWith(
      isDeleted: false,
      updatedAt: DateTime.now(),
    );
    
    await _qrCollection.doc(id).update(updated.toMap());
    return updated;
  }

  Future<void> permanentDelete(String id) async {
    final doc = await _qrCollection.doc(id).get();
    if (doc.exists) {
      final item = QrItemModel.fromMap(doc.data() as Map<String, dynamic>);
      if (item.cloudPath != null) {
        try {
          await _storage.ref(item.cloudPath).delete();
        } catch (_) {}
      }
      // Also delete analytics
      await _analyticsCollection.doc(item.qrId).delete();
    }
    await _qrCollection.doc(id).delete();
  }

  Future<Map<String, dynamic>> getAnalytics(String qrId) async {
    final doc = await _analyticsCollection.doc(qrId).get();
    if (!doc.exists) {
      return {
        'totalScans': 0,
        'todayScans': 0,
        'lastScanAt': null,
        'countryData': <String, int>{},
        'deviceData': <String, int>{},
      };
    }
    return doc.data() as Map<String, dynamic>;
  }

  Future<void> recordScan({
    required String qrId,
    String? country,
    String? deviceType,
  }) async {
    await _analyticsCollection.doc(qrId).update({
      'totalScans': FieldValue.increment(1),
      'todayScans': FieldValue.increment(1),
      'lastScanAt': DateTime.now().toIso8601String(),
      'countryData.$country': FieldValue.increment(1),
      'deviceData.$deviceType': FieldValue.increment(1),
    });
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

  Future<int> getTotalStorageUsed(String ownerId) async {
    final query = await _qrCollection
        .where('ownerId', isEqualTo: ownerId)
        .where('isDeleted', isEqualTo: false)
        .get();

    return query.docs.fold<int>(
      0,
      (sum, doc) => sum + (doc.data()['fileSize'] as int? ?? 0),
    );
  }

  Future<void> resetTodayScans() async {
    // This should be called daily by a cloud function or scheduled job
    final snapshot = await _analyticsCollection.get();
    for (final doc in snapshot.docs) {
      await doc.reference.update({'todayScans': 0});
    }
  }
}
