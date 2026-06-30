enum FileType {
  text,
  link,
  image,
  video,
  audio,
  document,
  file,
  folder,
}

enum SyncStatus {
  pending,
  uploading,
  synced,
  failed,
}

class FileModel {
  final String id;
  final String title;
  final String? description;

  final FileType type;

  final String path;

  final String qrId;

  final int fileSize;

  final bool isFavorite;

  final bool isDeleted;

  final int mode;

  final DateTime createdAt;

  final DateTime updatedAt;

  final SyncStatus syncStatus;

  const FileModel({
    required this.id,
    required this.title,
    this.description,
    required this.type,
    required this.path,
    required this.qrId,
    required this.fileSize,
    required this.mode,
    required this.createdAt,
    required this.updatedAt,
    this.isFavorite = false,
    this.isDeleted = false,
    this.syncStatus = SyncStatus.pending,
  });

  FileModel copyWith({
    String? id,
    String? title,
    String? description,
    FileType? type,
    String? path,
    String? qrId,
    int? fileSize,
    bool? isFavorite,
    bool? isDeleted,
    int? mode,
    DateTime? createdAt,
    DateTime? updatedAt,
    SyncStatus? syncStatus,
  }) {
    return FileModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      path: path ?? this.path,
      qrId: qrId ?? this.qrId,
      fileSize: fileSize ?? this.fileSize,
      mode: mode ?? this.mode,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isFavorite: isFavorite ?? this.isFavorite,
      isDeleted: isDeleted ?? this.isDeleted,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.name,
      'path': path,
      'qrId': qrId,
      'fileSize': fileSize,
      'mode': mode,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isFavorite': isFavorite,
      'isDeleted': isDeleted,
      'syncStatus': syncStatus.name,
    };
  }

  factory FileModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return FileModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      type: FileType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => FileType.file,
      ),
      path: json['path'] ?? '',
      qrId: json['qrId'] ?? '',
      fileSize: json['fileSize'] ?? 0,
      mode: json['mode'] ?? 1,
      createdAt: DateTime.parse(
        json['createdAt'],
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'],
      ),
      isFavorite: json['isFavorite'] ?? false,
      isDeleted: json['isDeleted'] ?? false,
      syncStatus: SyncStatus.values.firstWhere(
        (e) => e.name == json['syncStatus'],
        orElse: () => SyncStatus.pending,
      ),
    );
  }
}