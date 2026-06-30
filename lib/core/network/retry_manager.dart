import '../network/network_helper.dart';
import 'upload_service.dart';

class RetryManager {
  RetryManager._();

  static final RetryManager instance =
      RetryManager._();

  final List<UploadTaskModel> _queue = [];

  void addTask(
    UploadTaskModel task,
  ) {
    _queue.add(task);
  }

  Future<void> processQueue() async {
    final internet =
        await NetworkHelper.hasInternet();

    if (!internet) return;

    for (final task in List.of(_queue)) {
      final success =
          await UploadService.instance.upload(task);

      if (success) {
        _queue.remove(task);
      }
    }
  }

  int get pendingCount => _queue.length;
}