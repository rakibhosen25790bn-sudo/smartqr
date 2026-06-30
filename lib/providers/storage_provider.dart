import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants.dart';
import '../data/models/subscription_model.dart';
import '../providers/auth_provider.dart';
import '../services/storage_service.dart';

final storageQuotaProvider =
    FutureProvider.family<StorageQuotaModel, int>((ref, mode) async {
  final user = ref.watch(authProvider).user;
  if (user == null) {
    return StorageQuotaModel(mode: mode, usedBytes: 0, limitBytes: 0);
  }
  return StorageService.instance.getStorageQuota(user.id, mode);
});

final mode1StorageProvider = storageQuotaProvider(AppConstants.mode1);
final mode2StorageProvider = storageQuotaProvider(AppConstants.mode2);
final mode3StorageProvider = storageQuotaProvider(AppConstants.mode3);
