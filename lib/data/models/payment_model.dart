class PaymentModel {
  final String id;
  final String userId;
  final String transactionId;
  final PaymentMethod paymentMethod;
  final PaymentStatus status;
  final double amount;
  final DateTime createdAt;
  final DateTime? verifiedAt;
  final String? verifiedBy;
  final String? rejectionReason;
  final String? screenshotUrl;

  const PaymentModel({
    required this.id,
    required this.userId,
    required this.transactionId,
    required this.paymentMethod,
    required this.status,
    required this.amount,
    required this.createdAt,
    this.verifiedAt,
    this.verifiedBy,
    this.rejectionReason,
    this.screenshotUrl,
  });

  PaymentModel copyWith({
    String? id,
    String? userId,
    String? transactionId,
    PaymentMethod? paymentMethod,
    PaymentStatus? status,
    double? amount,
    DateTime? createdAt,
    DateTime? verifiedAt,
    String? verifiedBy,
    String? rejectionReason,
    String? screenshotUrl,
  }) {
    return PaymentModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      transactionId: transactionId ?? this.transactionId,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      status: status ?? this.status,
      amount: amount ?? this.amount,
      createdAt: createdAt ?? this.createdAt,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      verifiedBy: verifiedBy ?? this.verifiedBy,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      screenshotUrl: screenshotUrl ?? this.screenshotUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'transactionId': transactionId,
      'paymentMethod': paymentMethod.name,
      'status': status.name,
      'amount': amount,
      'createdAt': createdAt.toIso8601String(),
      'verifiedAt': verifiedAt?.toIso8601String(),
      'verifiedBy': verifiedBy,
      'rejectionReason': rejectionReason,
      'screenshotUrl': screenshotUrl,
    };
  }

  factory PaymentModel.fromMap(Map<String, dynamic> map) {
    return PaymentModel(
      id: map['id'] as String,
      userId: map['userId'] as String,
      transactionId: map['transactionId'] as String,
      paymentMethod: PaymentMethod.values.firstWhere(
        (e) => e.name == map['paymentMethod'],
        orElse: () => PaymentMethod.bkash,
      ),
      status: PaymentStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => PaymentStatus.pending,
      ),
      amount: (map['amount'] as num).toDouble(),
      createdAt: DateTime.parse(map['createdAt'] as String),
      verifiedAt: map['verifiedAt'] != null
          ? DateTime.parse(map['verifiedAt'] as String)
          : null,
      verifiedBy: map['verifiedBy'] as String?,
      rejectionReason: map['rejectionReason'] as String?,
      screenshotUrl: map['screenshotUrl'] as String?,
    );
  }
}

enum PaymentMethod { bkash, nagad }

enum PaymentStatus { pending, approved, rejected }
