import 'dart:io';

import 'package:permission_handler/permission_handler.dart';

class Permissions {
  Permissions._();

  /// Camera Permission
  static Future<bool> requestCamera() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  /// Storage Permission (Android)
  static Future<bool> requestStorage() async {
    if (Platform.isAndroid) {
      final status = await Permission.storage.request();
      return status.isGranted;
    }

    return true;
  }

  /// Photos Permission (iOS)
  static Future<bool> requestPhotos() async {
    final status = await Permission.photos.request();
    return status.isGranted;
  }

  /// Notification Permission
  static Future<bool> requestNotification() async {
    final status = await Permission.notification.request();
    return status.isGranted;
  }

  /// Microphone Permission
  static Future<bool> requestMicrophone() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  /// Manage External Storage (Android 11+)
  static Future<bool> requestManageStorage() async {
    final status =
        await Permission.manageExternalStorage.request();

    return status.isGranted;
  }

  /// Check Permission
  static Future<bool> isGranted(
    Permission permission,
  ) async {
    return await permission.isGranted;
  }

  /// Open App Settings
  static Future<void> openSettings() async {
    await openAppSettings();
  }
}