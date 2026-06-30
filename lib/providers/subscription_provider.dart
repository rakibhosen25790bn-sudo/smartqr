import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/subscription_model.dart';
import '../providers/auth_provider.dart';

final subscriptionProvider = Provider<SubscriptionModel>((ref) {
  final user = ref.watch(authProvider).user;
  if (user == null) {
    return const SubscriptionModel(userId: '');
  }
  return SubscriptionModel(
    userId: user.id,
    plan: user.isPremium ? 'premium' : 'free',
    status: user.subscriptionStatus,
    expiryDate: user.premiumExpiryDate,
    startDate: user.memberSince,
  );
});

final canAccessMode3Provider = Provider<bool>((ref) {
  return ref.watch(authProvider).isPremium;
});
