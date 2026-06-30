import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants.dart';
import '../models/qr_item_model.dart';
import '../models/user_model.dart';

@injectable
class Mode2Repository {
  Mode2Repository(this._firestore, this._storage);

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;
  final Uuid _uuid = const Uuid();

  CollectionReference get _qrCollection =>
      _firestore.collection('mode2_qr');

  Future<QrItemModel> createTextLinkQr({
    required String ownerId,
    required String title,
    required String content,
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
      contentType: QrContentType.text,
      content: content,
      fileSize: 0,
      mode: AppConstants.mode2,
      createdAt: now,
      updatedAt: now,
      isFavorite: false,
      isDeleted: false,
      syncStatus: SyncStatus.synced,
      description: description,
      metadata: metadata,
    );

    await _qrCollection.doc(item.id).set(item.toMap());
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

  Future<List<QrItemModel>> getFavoriteQrItems(String ownerId) async {
    final query = await _qrCollection
        .where('ownerId', isEqualTo: ownerId)
        .where('isFavorite', isEqualTo: true)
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
    }
    await _qrCollection.doc(id).delete();
  }

  Future<void> incrementScanCount(String qrId) async {
    final query = await _qrCollection
        .where('qrId', isEqualTo: qrId)
        .limit(1)
        .get();

    if (query.docs.isEmpty) return;
    
    final docRef = query.docs.first.reference;
    await docRef.update({
      'totalScans': FieldValue.increment(1),
      'lastScanAt': DateTime.now().toIso8601String(),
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
}
