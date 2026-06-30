import '../../core/constants.dart';

class UserModel {
  final String id;
  final String email;
  final String? displayName;
  final String? username;
  final String? phoneNumber;
  final String? photoUrl;
  final String? aboutMe;
  final AccountType accountType;
  final SubscriptionStatus subscriptionStatus;
  final DateTime? premiumExpiryDate;
  final DateTime memberSince;
  final int totalQrCreated;
  final int totalQrSaved;
  final int mode1StorageUsed;
  final int mode2StorageUsed;
  final int mode3StorageUsed;
  final int mode2StorageLimit;
  final int mode3StorageLimit;
  final DateTime? lastBackupDate;
  final bool syncEnabled;
  final String? authProvider;

  const UserModel({
    required this.id,
    required this.email,
    this.displayName,
    this.username,
    this.phoneNumber,
    this.photoUrl,
    this.aboutMe,
    this.accountType = AccountType.free,
    this.subscriptionStatus = SubscriptionStatus.expired,
    this.premiumExpiryDate,
    required this.memberSince,
    this.totalQrCreated = 0,
    this.totalQrSaved = 0,
    this.mode1StorageUsed = 0,
    this.mode2StorageUsed = 0,
    this.mode3StorageUsed = 0,
    this.mode2StorageLimit = AppConstants.mode2FreeLimit,
    this.mode3StorageLimit = AppConstants.mode3InitialLimit,
    this.lastBackupDate,
    this.syncEnabled = false,
    this.authProvider,
  });

  bool get isPremium =>
      accountType == AccountType.premium &&
      subscriptionStatus == SubscriptionStatus.active;

  int get totalStorageUsed =>
      mode1StorageUsed + mode2StorageUsed + mode3StorageUsed;

  UserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    String? username,
    String? phoneNumber,
    String? photoUrl,
    String? aboutMe,
    AccountType? accountType,
    SubscriptionStatus? subscriptionStatus,
    DateTime? premiumExpiryDate,
    DateTime? memberSince,
    int? totalQrCreated,
    int? totalQrSaved,
    int? mode1StorageUsed,
    int? mode2StorageUsed,
    int? mode3StorageUsed,
    int? mode2StorageLimit,
    int? mode3StorageLimit,
    DateTime? lastBackupDate,
    bool? syncEnabled,
    String? authProvider,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      username: username ?? this.username,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      photoUrl: photoUrl ?? this.photoUrl,
      aboutMe: aboutMe ?? this.aboutMe,
      accountType: accountType ?? this.accountType,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      premiumExpiryDate: premiumExpiryDate ?? this.premiumExpiryDate,
      memberSince: memberSince ?? this.memberSince,
      totalQrCreated: totalQrCreated ?? this.totalQrCreated,
      totalQrSaved: totalQrSaved ?? this.totalQrSaved,
      mode1StorageUsed: mode1StorageUsed ?? this.mode1StorageUsed,
      mode2StorageUsed: mode2StorageUsed ?? this.mode2StorageUsed,
      mode3StorageUsed: mode3StorageUsed ?? this.mode3StorageUsed,
      mode2StorageLimit: mode2StorageLimit ?? this.mode2StorageLimit,
      mode3StorageLimit: mode3StorageLimit ?? this.mode3StorageLimit,
      lastBackupDate: lastBackupDate ?? this.lastBackupDate,
      syncEnabled: syncEnabled ?? this.syncEnabled,
      authProvider: authProvider ?? this.authProvider,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'username': username,
      'phoneNumber': phoneNumber,
      'photoUrl': photoUrl,
      'aboutMe': aboutMe,
      'accountType': accountType.name,
      'subscriptionStatus': subscriptionStatus.name,
      'premiumExpiryDate': premiumExpiryDate?.toIso8601String(),
      'memberSince': memberSince.toIso8601String(),
      'totalQrCreated': totalQrCreated,
      'totalQrSaved': totalQrSaved,
      'mode1StorageUsed': mode1StorageUsed,
      'mode2StorageUsed': mode2StorageUsed,
      'mode3StorageUsed': mode3StorageUsed,
      'mode2StorageLimit': mode2StorageLimit,
      'mode3StorageLimit': mode3StorageLimit,
      'lastBackupDate': lastBackupDate?.toIso8601String(),
      'syncEnabled': syncEnabled,
      'authProvider': authProvider,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      email: map['email'] as String,
      displayName: map['displayName'] as String?,
      username: map['username'] as String?,
      phoneNumber: map['phoneNumber'] as String?,
      photoUrl: map['photoUrl'] as String?,
      aboutMe: map['aboutMe'] as String?,
      accountType: AccountType.values.firstWhere(
        (e) => e.name == map['accountType'],
        orElse: () => AccountType.free,
      ),
      subscriptionStatus: SubscriptionStatus.values.firstWhere(
        (e) => e.name == map['subscriptionStatus'],
        orElse: () => SubscriptionStatus.expired,
      ),
      premiumExpiryDate: map['premiumExpiryDate'] != null
          ? DateTime.parse(map['premiumExpiryDate'] as String)
          : null,
      memberSince: DateTime.parse(map['memberSince'] as String),
      totalQrCreated: map['totalQrCreated'] as int? ?? 0,
      totalQrSaved: map['totalQrSaved'] as int? ?? 0,
      mode1StorageUsed: map['mode1StorageUsed'] as int? ?? 0,
      mode2StorageUsed: map['mode2StorageUsed'] as int? ?? 0,
      mode3StorageUsed: map['mode3StorageUsed'] as int? ?? 0,
      mode2StorageLimit:
          map['mode2StorageLimit'] as int? ?? AppConstants.mode2FreeLimit,
      mode3StorageLimit:
          map['mode3StorageLimit'] as int? ?? AppConstants.mode3InitialLimit,
      lastBackupDate: map['lastBackupDate'] != null
          ? DateTime.parse(map['lastBackupDate'] as String)
          : null,
      syncEnabled: map['syncEnabled'] as bool? ?? false,
      authProvider: map['authProvider'] as String?,
    );
  }
}
