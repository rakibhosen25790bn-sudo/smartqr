import 'dart:io';

import '../network/network_helper.dart';

enum UploadStatus {
  pending,
  uploading,
  success,
  failed,
}

class UploadTaskModel {
  final String id;
  final File file;

  UploadStatus status;
  double progress;

  UploadTaskModel({
    required this.id,
    required this.file,
    this.status = UploadStatus.pending,
    this.progress = 0,
  });
}

class UploadService {
  UploadService._();

  static final UploadService instance =
      UploadService._();

  Future<bool> upload(
    UploadTaskModel task,
  ) async {
    try {
      final internet =
          await NetworkHelper.hasInternet();

      if (!internet) {
        task.status = UploadStatus.pending;
        return false;
      }

      task.status = UploadStatus.uploading;

      for (int i = 1; i <= 100; i++) {
        await Future.delayed(
          const Duration(milliseconds: 50),
        );

        task.progress = i / 100;
      }

      task.status = UploadStatus.success;

      return true;
    } catch (_) {
      task.status = UploadStatus.failed;
      return false;
    }
  }
}