import 'package:flutter/material.dart';

class SubscriptionProvider extends ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  bool _isPremium = false;

  bool get isPremium => _isPremium;

  String _planName = 'Free';

  String get planName => _planName;

  DateTime? _expiryDate;

  DateTime? get expiryDate => _expiryDate;

  String? _transactionId;

  String? get transactionId =>
      _transactionId;

  String? _errorMessage;

  String? get errorMessage =>
      _errorMessage;

  // ==========================
  // Initialize
  // ==========================

  Future<void> initialize() async {
    notifyListeners();
  }

  // ==========================
  // Upgrade Plan
  // ==========================

  Future<bool> upgradeSubscription({
    required String plan,
    required String transactionId,
    required DateTime expiryDate,
  }) async {
    try {
      _setLoading(true);

      _isPremium = true;

      _planName = plan;

      _transactionId = transactionId;

      _expiryDate = expiryDate;

      _errorMessage = null;

      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Cancel Subscription
  // ==========================

  Future<void> cancelSubscription()
      async {
    try {
      _setLoading(true);

      _isPremium = false;

      _planName = 'Free';

      _transactionId = null;

      _expiryDate = null;

      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Check Expiry
  // ==========================

  bool get isExpired {
    if (_expiryDate == null) {
      return true;
    }

    return DateTime.now()
        .isAfter(_expiryDate!);
  }

  // ==========================
  // Remaining Days
  // ==========================

  int get remainingDays {
    if (_expiryDate == null) {
      return 0;
    }

    return _expiryDate!
        .difference(DateTime.now())
        .inDays;
  }

  // ==========================
  // Verify Transaction
  // ==========================

  Future<bool> verifyTransaction(
    String transactionId,
  ) async {
    try {
      _setLoading(true);

      // Firebase Verify Logic

      return true;
    } catch (_) {
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Access Control
  // ==========================

  bool canUseMode3() {
    return _isPremium && !isExpired;
  }

  bool canUseAdvancedAnalytics() {
    return _isPremium && !isExpired;
  }

  bool canUseUnlimitedStorage() {
    return _isPremium && !isExpired;
  }

  bool canUseDynamicQr() {
    return _isPremium && !isExpired;
  }

  // ==========================
  // Downgrade Expired User
  // ==========================

  Future<void> checkSubscriptionStatus()
      async {
    if (isExpired) {
      _isPremium = false;

      _planName = 'Free';

      notifyListeners();
    }
  }

  // ==========================
  // Helpers
  // ==========================

  void clearError() {
    _errorMessage = null;

    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;

    notifyListeners();
  }
}