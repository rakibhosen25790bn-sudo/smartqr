import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class FileHandlerService {
  FileHandlerService._();
  static final FileHandlerService instance = FileHandlerService._();

  final ImagePicker _imagePicker = ImagePicker();
  final Uuid _uuid = const Uuid();

  /// Get app documents directory for Mode 1 storage
  Future<Directory> getAppDirectory() async {
    return getApplicationDocumentsDirectory();
  }

  /// Get Mode 1 specific directory
  Future<Directory> getMode1Directory() async {
    final appDir = await getAppDirectory();
    final mode1Dir = Directory(p.join(appDir.path, 'mode1'));
    if (!await mode1Dir.exists()) {
      await mode1Dir.create(recursive: true);
    }
    return mode1Dir;
  }

  /// Pick a file from device
  Future<FilePickerResult?> pickFile({
    List<String>? allowedExtensions,
    bool withData = false,
  }) async {
    return await FilePicker.platform.pickFiles(
      type: allowedExtensions != null
          ? FileType.custom
          : FileType.any,
      allowedExtensions: allowedExtensions,
      withData: withData,
    );
  }

  /// Pick image from gallery
  Future<File?> pickImageFromGallery() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 100,
    );
    if (image == null) return null;
    return File(image.path);
  }

  /// Pick video from gallery
  Future<File?> pickVideoFromGallery() async {
    final XFile? video = await _imagePicker.pickVideo(
      source: ImageSource.gallery,
    );
    if (video == null) return null;
    return File(video.path);
  }

  /// Copy file to Mode 1 storage
  Future<String> copyFileToMode1Storage(File sourceFile) async {
    final mode1Dir = await getMode1Directory();
    final extension = p.extension(sourceFile.path);
    final fileName = '${_uuid.v4()}$extension';
    final targetPath = p.join(mode1Dir.path, fileName);
    
    await sourceFile.copy(targetPath);
    return targetPath;
  }

  /// Save file to Mode 1 storage from bytes
  Future<String> saveBytesToMode1Storage(
    String fileName,
    List<int> bytes,
  ) async {
    final mode1Dir = await getMode1Directory();
    final targetPath = p.join(mode1Dir.path, fileName);
    final file = File(targetPath);
    await file.writeAsBytes(bytes);
    return targetPath;
  }

  /// Delete file from Mode 1 storage
  Future<void> deleteFile(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }

  /// Get file size in bytes
  Future<int> getFileSize(String filePath) async {
    final file = File(filePath);
    if (!await file.exists()) return 0;
    return await file.length();
  }

  /// Check if file exists
  Future<bool> fileExists(String filePath) async {
    return await File(filePath).exists();
  }

  /// Format file size for display
  String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  /// Get file type from extension
  String getFileType(String filePath) {
    final extension = p.extension(filePath).toLowerCase();
    switch (extension) {
      case '.jpg':
      case '.jpeg':
      case '.png':
      case '.gif':
      case '.webp':
        return 'image';
      case '.mp4':
      case '.mkv':
      case '.avi':
      case '.mov':
        return 'video';
      case '.mp3':
      case '.wav':
      case '.aac':
        return 'audio';
      case '.pdf':
        return 'pdf';
      case '.doc':
      case '.docx':
        return 'document';
      case '.xls':
      case '.xlsx':
        return 'spreadsheet';
      case '.ppt':
      case '.pptx':
        return 'presentation';
      case '.zip':
      case '.rar':
        return 'archive';
      default:
        return 'file';
    }
  }

  /// Get supported file types for Mode 1
  Map<String, List<String>> getSupportedFileTypes() {
    return {
      'image': ['.jpg', '.jpeg', '.png', '.gif', '.webp'],
      'video': ['.mp4', '.mkv', '.avi', '.mov'],
      'audio': ['.mp3', '.wav', '.aac'],
      'document': ['.pdf', '.doc', '.docx', '.txt'],
      'spreadsheet': ['.xls', '.xlsx', '.csv'],
      'presentation': ['.ppt', '.pptx'],
      'archive': ['.zip', '.rar'],
    };
  }

  /// Check if file type is supported
  bool isFileTypeSupported(String filePath) {
    final extension = p.extension(filePath).toLowerCase();
    final supportedTypes = getSupportedFileTypes();
    for (final types in supportedTypes.values) {
      if (types.contains(extension)) return true;
    }
    return false;
  }

  /// Get total storage used by Mode 1
  Future<int> getTotalMode1Storage() async {
    final mode1Dir = await getMode1Directory();
    if (!await mode1Dir.exists()) return 0;

    int totalSize = 0;
    await for (final entity in mode1Dir.list(recursive: true)) {
      if (entity is File) {
        totalSize += await entity.length();
      }
    }
    return totalSize;
  }

  /// Get storage by type for Mode 1
  Future<Map<String, int>> getStorageByType() async {
    final mode1Dir = await getMode1Directory();
    if (!await mode1Dir.exists()) return {};

    final storageByType = <String, int>{};
    await for (final entity in mode1Dir.list(recursive: true)) {
      if (entity is File) {
        final type = getFileType(entity.path);
        final size = await entity.length();
        storageByType[type] = (storageByType[type] ?? 0) + size;
      }
    }
    return storageByType;
  }

  /// Clear all Mode 1 data
  Future<void> clearMode1Data() async {
    final mode1Dir = await getMode1Directory();
    if (await mode1Dir.exists()) {
      await mode1Dir.delete(recursive: true);
      await mode1Dir.create(recursive: true);
    }
  }
}
