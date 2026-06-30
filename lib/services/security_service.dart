import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:local_auth/local_auth.dart';

import '../../core/constants.dart';

enum LockType { none, pin, biometric, both }

class SecurityService {
  SecurityService._();
  static final SecurityService instance = SecurityService._();

  final LocalAuthentication _localAuth = LocalAuthentication();
  late final Box _settingsBox;
  Timer? _autoLockTimer;
  final StreamController<bool> _lockController = StreamController<bool>.broadcast();

  Stream<bool> get lockStream => _lockController.stream;

  Future<void> initialize() async {
    _settingsBox = await Hive.openBox(AppConstants.settingsBox);
    _startAutoLockTimer();
  }

  /// Check if device supports biometric authentication
  Future<bool> isBiometricAvailable() async {
    try {
      final isAvailable = await _localAuth.canCheckBiometrics;
      final isDeviceSupported = await _localAuth.isDeviceSupported();
      return isAvailable && isDeviceSupported;
    } catch (e) {
      return false;
    }
  }

  /// Get available biometric types
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } catch (e) {
      return [];
    }
  }

  /// Authenticate with biometrics
  Future<bool> authenticateWithBiometrics({String? reason}) async {
    try {
      final isAvailable = await isBiometricAvailable();
      if (!isAvailable) return false;

      final authenticated = await _localAuth.authenticate(
        localizedReason: reason ?? 'Authenticate to access SmartQr',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
      return authenticated;
    } catch (e) {
      return false;
    }
  }

  /// Set PIN
  Future<void> setPin(String pin) async {
    await _settingsBox.put('app_pin', pin);
    await _settingsBox.put('lock_type', LockType.pin.name);
  }

  /// Verify PIN
  Future<bool> verifyPin(String pin) async {
    final storedPin = _settingsBox.get('app_pin') as String?;
    return storedPin == pin;
  }

  /// Enable biometric lock
  Future<void> enableBiometricLock() async {
    final currentType = getLockType();
    if (currentType == LockType.pin) {
      await _settingsBox.put('lock_type', LockType.both.name);
    } else {
      await _settingsBox.put('lock_type', LockType.biometric.name);
    }
  }

  /// Disable biometric lock
  Future<void> disableBiometricLock() async {
    final currentType = getLockType();
    if (currentType == LockType.both) {
      await _settingsBox.put('lock_type', LockType.pin.name);
    } else {
      await _settingsBox.put('lock_type', LockType.none.name);
    }
  }

  /// Get current lock type
  LockType getLockType() {
    final typeStr = _settingsBox.get('lock_type') as String?;
    if (typeStr == null) return LockType.none;
    return LockType.values.firstWhere(
      (e) => e.name == typeStr,
      orElse: () => LockType.none,
    );
  }

  /// Check if app lock is enabled
  bool isLockEnabled() {
    return getLockType() != LockType.none;
  }

  /// Check if PIN is set
  bool isPinSet() {
    return _settingsBox.get('app_pin') != null;
  }

  /// Set auto-lock timer (in seconds)
  Future<void> setAutoLockTimer(int seconds) async {
    await _settingsBox.put('auto_lock_timer', seconds);
    _restartAutoLockTimer();
  }

  /// Get auto-lock timer value
  int getAutoLockTimer() {
    return _settingsBox.get('auto_lock_timer', defaultValue: 60) as int;
  }

  /// Start auto-lock timer
  void _startAutoLockTimer() {
    _restartAutoLockTimer();
  }

  /// Restart auto-lock timer
  void _restartAutoLockTimer() {
    _autoLockTimer?.cancel();
    final seconds = getAutoLockTimer();
    if (seconds > 0) {
      _autoLockTimer = Timer(Duration(seconds: seconds), () {
        _lockController.add(true); // Trigger lock
      });
    }
  }

  /// Reset auto-lock timer (call on user interaction)
  void resetAutoLockTimer() {
    _restartAutoLockTimer();
  }

  /// Disable auto-lock
  Future<void> disableAutoLock() async {
    await _settingsBox.put('auto_lock_timer', 0);
    _autoLockTimer?.cancel();
  }

  /// Disable all locks
  Future<void> disableAllLocks() async {
    await _settingsBox.delete('app_pin');
    await _settingsBox.put('lock_type', LockType.none.name);
    await disableAutoLock();
  }

  /// Perform authentication based on lock type
  Future<bool> authenticate({String? reason}) async {
    final lockType = getLockType();
    
    switch (lockType) {
      case LockType.none:
        return true;
      case LockType.biometric:
        return await authenticateWithBiometrics(reason: reason);
      case LockType.pin:
        // PIN authentication handled by UI
        return false;
      case LockType.both:
        // Try biometric first, fall back to PIN
        final biometricSuccess = await authenticateWithBiometrics(reason: reason);
        if (biometricSuccess) return true;
        // PIN authentication handled by UI
        return false;
    }
  }

  /// Change PIN
  Future<bool> changePin(String oldPin, String newPin) async {
    if (!await verifyPin(oldPin)) return false;
    await setPin(newPin);
    return true;
  }

  void dispose() {
    _autoLockTimer?.cancel();
    _lockController.close();
  }
}

/// Provider for security service
final securityServiceProvider = Provider<SecurityService>((ref) {
  return SecurityService.instance;
});

/// Provider for lock status stream
final lockStatusProvider = StreamProvider<bool>((ref) {
  return ref.watch(securityServiceProvider).lockStream;
});

/// Provider for lock type
final lockTypeProvider = Provider<LockType>((ref) {
  return ref.watch(securityServiceProvider).getLockType();
});

/// Provider for auto-lock timer
final autoLockTimerProvider = Provider<int>((ref) {
  return ref.watch(securityServiceProvider).getAutoLockTimer();
});
