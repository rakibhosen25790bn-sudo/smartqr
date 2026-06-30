import '../network/network_helper.dart';
import 'retry_manager.dart';

enum SyncStatus {
  synced,
  syncing,
  pending,
  failed,
}

class SyncService {
  SyncService._();

  static final SyncService instance =
      SyncService._();

  SyncStatus status = SyncStatus.synced;

  Future<void> syncAll() async {
    try {
      final internet =
          await NetworkHelper.hasInternet();

      if (!internet) {
        status = SyncStatus.pending;
        return;
      }

      status = SyncStatus.syncing;

      await RetryManager.instance.processQueue();

      status = SyncStatus.synced;
    } catch (_) {
      status = SyncStatus.failed;
    }
  }
}