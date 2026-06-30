import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants.dart';
import '../models/user_model.dart';
import '../repositories/mode1_repository.dart';
import '../repositories/mode2_repository.dart';
import '../repositories/mode3_repository.dart';

class StorageTrackingService {
  StorageTrackingService._();
  static final StorageTrackingService instance = StorageTrackingService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Update user storage usage in Firestore
  Future<void> updateUserStorageUsage(String userId) async {
    try {
      final userDoc = await _firestore.collection('users').doc(userId).get();
      if (!userDoc.exists) return;

      final user = UserModel.fromMap(userDoc.data() as Map<String, dynamic>);
      
      // Calculate storage from Mode 2 and Mode 3 (cloud storage)
      // Mode 1 is local storage, not tracked in Firestore
      final mode2Used = await _calculateMode2Storage(userId);
      final mode3Used = await _calculateMode3Storage(userId);

      await _firestore.collection('users').doc(userId).update({
        'mode2StorageUsed': mode2Used,
        'mode3StorageUsed': mode3Used,
      });
    } catch (e) {
      // Log error but don't throw to avoid blocking operations
      print('Error updating storage usage: $e');
    }
  }

  /// Calculate Mode 2 storage usage
  Future<int> _calculateMode2Storage(String userId) async {
    try {
      final query = await _firestore
          .collection('mode2_qr')
          .where('ownerId', isEqualTo: userId)
          .where('isDeleted', isEqualTo: false)
          .get();

      return query.docs.fold<int>(
        0,
        (sum, doc) => sum + (doc.data()['fileSize'] as int? ?? 0),
      );
    } catch (e) {
      return 0;
    }
  }

  /// Calculate Mode 3 storage usage
  Future<int> _calculateMode3Storage(String userId) async {
    try {
      final query = await _firestore
          .collection('mode3_qr')
          .where('ownerId', isEqualTo: userId)
          .where('isDeleted', isEqualTo: false)
          .get();

      return query.docs.fold<int>(
        0,
        (sum, doc) => sum + (doc.data()['fileSize'] as int? ?? 0),
      );
    } catch (e) {
      return 0;
    }
  }

  /// Get storage breakdown by type
  Future<Map<String, int>> getStorageBreakdown(String userId) async {
    final mode1Used = await _calculateMode1Storage(userId);
    final mode2Used = await _calculateMode2Storage(userId);
    final mode3Used = await _calculateMode3Storage(userId);

    return {
      'mode1': mode1Used,
      'mode2': mode2Used,
      'mode3': mode3Used,
      'total': mode1Used + mode2Used + mode3Used,
    };
  }

  /// Calculate Mode 1 storage (local)
  Future<int> _calculateMode1Storage(String userId) async {
    // Mode 1 uses local Hive storage, calculate from repository
    try {
      final repo = Mode1Repository(null);
      await repo.initialize();
      return await repo.getTotalStorageUsed(userId);
    } catch (e) {
      return 0;
    }
  }

  /// Check if user has storage space for new content
  Future<bool> hasStorageSpace(String userId, int fileSize, int mode) async {
    final userDoc = await _firestore.collection('users').doc(userId).get();
    if (!userDoc.exists) return false;

    final user = UserModel.fromMap(userDoc.data() as Map<String, dynamic>);
    
    int currentUsed;
    int limit;

    if (mode == AppConstants.mode2) {
      currentUsed = user.mode2StorageUsed;
      limit = user.mode2StorageLimit;
    } else if (mode == AppConstants.mode3) {
      currentUsed = user.mode3StorageUsed;
      limit = user.mode3StorageLimit;
    } else {
      // Mode 1 - device dependent, always allow
      return true;
    }

    return (currentUsed + fileSize) <= limit;
  }

  /// Stream for real-time storage updates
  Stream<Map<String, int>> watchStorageUsage(String userId) {
    return _firestore.collection('users').doc(userId).snapshots().map((doc) {
      if (!doc.exists) return {'mode1': 0, 'mode2': 0, 'mode3': 0, 'total': 0};
      
      final data = doc.data() as Map<String, dynamic>;
      final mode1 = data['mode1StorageUsed'] as int? ?? 0;
      final mode2 = data['mode2StorageUsed'] as int? ?? 0;
      final mode3 = data['mode3StorageUsed'] as int? ?? 0;

      return {
        'mode1': mode1,
        'mode2': mode2,
        'mode3': mode3,
        'total': mode1 + mode2 + mode3,
      };
    });
  }

  /// Format bytes for display
  String formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  /// Get storage percentage
  double getStoragePercentage(int used, int limit) {
    if (limit <= 0) return 0;
    return used / limit;
  }

  /// Check if storage limit is reached
  bool isStorageLimitReached(int used, int limit) {
    return used >= limit;
  }

  /// Get storage warning threshold (80%)
  bool isNearStorageLimit(int used, int limit) {
    if (limit <= 0) return false;
    return (used / limit) >= 0.8;
  }
}

/// Provider for storage tracking service
final storageTrackingServiceProvider = Provider<StorageTrackingService>((ref) {
  return StorageTrackingService.instance;
});

/// Provider for storage usage stream
final storageUsageStreamProvider = StreamProvider.family<Map<String, int>, String>(
  (ref, userId) {
    return ref.watch(storageTrackingServiceProvider).watchStorageUsage(userId);
  },
);
