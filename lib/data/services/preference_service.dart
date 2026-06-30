import 'package:hive_flutter/hive_flutter.dart';

class LocalDbService {
  LocalDbService._();

  static final LocalDbService instance =
      LocalDbService._();

  static const String qrBox = 'qr_box';
  static const String fileBox = 'file_box';
  static const String userBox = 'user_box';
  static const String settingsBox =
      'settings_box';
  static const String syncQueueBox =
      'sync_queue_box';

  // ==========================
  // Initialize Hive
  // ==========================

  Future<void> initialize() async {
    await Hive.initFlutter();

    await Hive.openBox(qrBox);
    await Hive.openBox(fileBox);
    await Hive.openBox(userBox);
    await Hive.openBox(settingsBox);
    await Hive.openBox(syncQueueBox);
  }

  // ==========================
  // QR BOX
  // ==========================

  Box get qrStorage =>
      Hive.box(qrBox);

  // ==========================
  // FILE BOX
  // ==========================

  Box get fileStorage =>
      Hive.box(fileBox);

  // ==========================
  // USER BOX
  // ==========================

  Box get userStorage =>
      Hive.box(userBox);

  // ==========================
  // SETTINGS BOX
  // ==========================

  Box get settingsStorage =>
      Hive.box(settingsBox);

  // ==========================
  // SYNC QUEUE BOX
  // ==========================

  Box get syncQueueStorage =>
      Hive.box(syncQueueBox);

  // ==========================
  // Generic Save
  // ==========================

  Future<void> save({
    required String boxName,
    required String key,
    required dynamic value,
  }) async {
    await Hive.box(boxName).put(
      key,
      value,
    );
  }

  // ==========================
  // Generic Read
  // ==========================

  T? read<T>({
    required String boxName,
    required String key,
  }) {
    return Hive.box(boxName)
        .get(key) as T?;
  }

  // ==========================
  // Delete Item
  // ==========================

  Future<void> delete({
    required String boxName,
    required String key,
  }) async {
    await Hive.box(boxName).delete(
      key,
    );
  }

  // ==========================
  // Clear Box
  // ==========================

  Future<void> clearBox(
    String boxName,
  ) async {
    await Hive.box(boxName).clear();
  }

  // ==========================
  // Check Exists
  // ==========================

  bool contains({
    required String boxName,
    required String key,
  }) {
    return Hive.box(boxName)
        .containsKey(key);
  }

  // ==========================
  // Get All Values
  // ==========================

  List<dynamic> getAll(
    String boxName,
  ) {
    return Hive.box(boxName)
        .values
        .toList();
  }

  // ==========================
  // Close Database
  // ==========================

  Future<void> close() async {
    await Hive.close();
  }
}