import '../../core/constants.dart';

class SubscriptionModel {
  final String userId;
  final String plan;
  final SubscriptionStatus status;
  final DateTime? startDate;
  final DateTime? expiryDate;
  final String? lastTransactionId;
  final String? paymentMethod;
  final DateTime? lastPaymentDate;
  final List<PaymentRecord> paymentHistory;

  const SubscriptionModel({
    required this.userId,
    this.plan = AppConstants.planFree,
    this.status = SubscriptionStatus.expired,
    this.startDate,
    this.expiryDate,
    this.lastTransactionId,
    this.paymentMethod,
    this.lastPaymentDate,
    this.paymentHistory = const [],
  });

  bool get isPremiumActive =>
      plan == AppConstants.planPremium && status == SubscriptionStatus.active;

  int? get remainingDays {
    if (expiryDate == null) return null;
    return expiryDate!.difference(DateTime.now()).inDays;
  }

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'plan': plan,
        'status': status.name,
        'startDate': startDate?.toIso8601String(),
        'expiryDate': expiryDate?.toIso8601String(),
        'lastTransactionId': lastTransactionId,
        'paymentMethod': paymentMethod,
        'lastPaymentDate': lastPaymentDate?.toIso8601String(),
        'paymentHistory': paymentHistory.map((e) => e.toMap()).toList(),
      };

  factory SubscriptionModel.fromMap(Map<String, dynamic> map) {
    return SubscriptionModel(
      userId: map['userId'] as String,
      plan: map['plan'] as String? ?? AppConstants.planFree,
      status: SubscriptionStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => SubscriptionStatus.expired,
      ),
      startDate: map['startDate'] != null
          ? DateTime.parse(map['startDate'] as String)
          : null,
      expiryDate: map['expiryDate'] != null
          ? DateTime.parse(map['expiryDate'] as String)
          : null,
      lastTransactionId: map['lastTransactionId'] as String?,
      paymentMethod: map['paymentMethod'] as String?,
      lastPaymentDate: map['lastPaymentDate'] != null
          ? DateTime.parse(map['lastPaymentDate'] as String)
          : null,
      paymentHistory: (map['paymentHistory'] as List<dynamic>?)
              ?.map((e) => PaymentRecord.fromMap(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class PaymentRecord {
  final String transactionId;
  final double amount;
  final DateTime date;
  final String status;
  final String? paymentMethod;

  const PaymentRecord({
    required this.transactionId,
    required this.amount,
    required this.date,
    required this.status,
    this.paymentMethod,
  });

  Map<String, dynamic> toMap() => {
        'transactionId': transactionId,
        'amount': amount,
        'date': date.toIso8601String(),
        'status': status,
        'paymentMethod': paymentMethod,
      };

  factory PaymentRecord.fromMap(Map<String, dynamic> map) {
    return PaymentRecord(
      transactionId: map['transactionId'] as String,
      amount: (map['amount'] as num).toDouble(),
      date: DateTime.parse(map['date'] as String),
      status: map['status'] as String,
      paymentMethod: map['paymentMethod'] as String?,
    );
  }
}

class StorageQuotaModel {
  final int mode;
  final int usedBytes;
  final int limitBytes;

  const StorageQuotaModel({
    required this.mode,
    required this.usedBytes,
    required this.limitBytes,
  });

  double get usagePercent =>
      limitBytes > 0 ? (usedBytes / limitBytes * 100).clamp(0, 100) : 0;

  int get remainingBytes => (limitBytes - usedBytes).clamp(0, limitBytes);

  bool get isLimitReached => usedBytes >= limitBytes;

  bool canUpload(int fileSize) => usedBytes + fileSize <= limitBytes;

  String get formattedUsed => _formatBytes(usedBytes);
  String get formattedLimit => _formatBytes(limitBytes);

  static String _formatBytes(int bytes) {
    if (bytes >= 1073741824) {
      return '${(bytes / 1073741824).toStringAsFixed(1)} GB';
    } else if (bytes >= 1048576) {
      return '${(bytes / 1048576).toStringAsFixed(1)} MB';
    } else if (bytes >= 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '$bytes B';
  }
}
