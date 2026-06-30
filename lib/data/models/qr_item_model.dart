import '../../core/constants.dart';

class QrItemModel {
  final String id;
  final String qrId;
  final String ownerId;
  final String title;
  final QrContentType contentType;
  final String content;
  final String? localPath;
  final String? cloudPath;
  final int fileSize;
  final int mode;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isFavorite;
  final bool isDeleted;
  final SyncStatus syncStatus;
  final double? uploadProgress;
  final String? description;
  final Map<String, dynamic>? metadata;

  const QrItemModel({
    required this.id,
    required this.qrId,
    required this.ownerId,
    required this.title,
    required this.contentType,
    required this.content,
    this.localPath,
    this.cloudPath,
    this.fileSize = 0,
    required this.mode,
    required this.createdAt,
    required this.updatedAt,
    this.isFavorite = false,
    this.isDeleted = false,
    this.syncStatus = SyncStatus.synced,
    this.uploadProgress,
    this.description,
    this.metadata,
  });

  bool canEdit(String currentUserId) => ownerId == currentUserId;

  String get qrData => {
        'qr_id': qrId,
        'owner_id': ownerId,
        'content': content,
        'mode': mode,
        'type': contentType.name,
      }.toString();

  QrItemModel copyWith({
    String? id,
    String? qrId,
    String? ownerId,
    String? title,
    QrContentType? contentType,
    String? content,
    String? localPath,
    String? cloudPath,
    int? fileSize,
    int? mode,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isFavorite,
    bool? isDeleted,
    SyncStatus? syncStatus,
    double? uploadProgress,
    String? description,
    Map<String, dynamic>? metadata,
  }) {
    return QrItemModel(
      id: id ?? this.id,
      qrId: qrId ?? this.qrId,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      contentType: contentType ?? this.contentType,
      content: content ?? this.content,
      localPath: localPath ?? this.localPath,
      cloudPath: cloudPath ?? this.cloudPath,
      fileSize: fileSize ?? this.fileSize,
      mode: mode ?? this.mode,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isFavorite: isFavorite ?? this.isFavorite,
      isDeleted: isDeleted ?? this.isDeleted,
      syncStatus: syncStatus ?? this.syncStatus,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      description: description ?? this.description,
      metadata: metadata ?? this.metadata,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'qrId': qrId,
      'ownerId': ownerId,
      'title': title,
      'contentType': contentType.name,
      'content': content,
      'localPath': localPath,
      'cloudPath': cloudPath,
      'fileSize': fileSize,
      'mode': mode,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isFavorite': isFavorite,
      'isDeleted': isDeleted,
      'syncStatus': syncStatus.name,
      'uploadProgress': uploadProgress,
      'description': description,
      'metadata': metadata,
    };
  }

  factory QrItemModel.fromMap(Map<String, dynamic> map) {
    return QrItemModel(
      id: map['id'] as String,
      qrId: map['qrId'] as String,
      ownerId: map['ownerId'] as String,
      title: map['title'] as String,
      contentType: QrContentType.values.firstWhere(
        (e) => e.name == map['contentType'],
        orElse: () => QrContentType.text,
      ),
      content: map['content'] as String,
      localPath: map['localPath'] as String?,
      cloudPath: map['cloudPath'] as String?,
      fileSize: map['fileSize'] as int? ?? 0,
      mode: map['mode'] as int,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
      isFavorite: map['isFavorite'] as bool? ?? false,
      isDeleted: map['isDeleted'] as bool? ?? false,
      syncStatus: SyncStatus.values.firstWhere(
        (e) => e.name == map['syncStatus'],
        orElse: () => SyncStatus.synced,
      ),
      uploadProgress: (map['uploadProgress'] as num?)?.toDouble(),
      description: map['description'] as String?,
      metadata: map['metadata'] as Map<String, dynamic>?,
    );
  }
}

class ScanHistoryItem {
  final String id;
  final String content;
  final QrContentType contentType;
  final DateTime scannedAt;
  final String? title;

  const ScanHistoryItem({
    required this.id,
    required this.content,
    required this.contentType,
    required this.scannedAt,
    this.title,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'content': content,
        'contentType': contentType.name,
        'scannedAt': scannedAt.toIso8601String(),
        'title': title,
      };

  factory ScanHistoryItem.fromMap(Map<String, dynamic> map) {
    return ScanHistoryItem(
      id: map['id'] as String,
      content: map['content'] as String,
      contentType: QrContentType.values.firstWhere(
        (e) => e.name == map['contentType'],
        orElse: () => QrContentType.text,
      ),
      scannedAt: DateTime.parse(map['scannedAt'] as String),
      title: map['title'] as String?,
    );
  }
}

class UploadQueueItem {
  final String id;
  final String filePath;
  final int fileSize;
  final int mode;
  final String userId;
  final int retryCount;
  final DateTime createdAt;
  final String? qrItemId;

  const UploadQueueItem({
    required this.id,
    required this.filePath,
    required this.fileSize,
    required this.mode,
    required this.userId,
    this.retryCount = 0,
    required this.createdAt,
    this.qrItemId,
  });

  UploadQueueItem copyWith({int? retryCount}) {
    return UploadQueueItem(
      id: id,
      filePath: filePath,
      fileSize: fileSize,
      mode: mode,
      userId: userId,
      retryCount: retryCount ?? this.retryCount,
      createdAt: createdAt,
      qrItemId: qrItemId,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'filePath': filePath,
        'fileSize': fileSize,
        'mode': mode,
        'userId': userId,
        'retryCount': retryCount,
        'createdAt': createdAt.toIso8601String(),
        'qrItemId': qrItemId,
      };

  factory UploadQueueItem.fromMap(Map<String, dynamic> map) {
    return UploadQueueItem(
      id: map['id'] as String,
      filePath: map['filePath'] as String,
      fileSize: map['fileSize'] as int,
      mode: map['mode'] as int,
      userId: map['userId'] as String,
      retryCount: map['retryCount'] as int? ?? 0,
      createdAt: DateTime.parse(map['createdAt'] as String),
      qrItemId: map['qrItemId'] as String?,
    );
  }
}
