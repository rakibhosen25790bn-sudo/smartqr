import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

class BiometricService {
  BiometricService._();

  static final LocalAuthentication _auth =
      LocalAuthentication();

  /// Device supports biometric?
  static Future<bool> isBiometricSupported() async {
    try {
      return await _auth.isDeviceSupported();
    } catch (_) {
      return false;
    }
  }

  /// Biometric available?
  static Future<bool> canCheckBiometrics() async {
    try {
      return await _auth.canCheckBiometrics;
    } catch (_) {
      return false;
    }
  }

  /// Available biometric types
  static Future<List<BiometricType>>
      getAvailableBiometrics() async {
    try {
      return await _auth.getAvailableBiometrics();
    } catch (_) {
      return [];
    }
  }

  /// Authenticate user
  static Future<bool> authenticate({
    String reason =
        'Please authenticate to access SmartQr',
  }) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          biometricOnly: false,
          stickyAuth: true,
          sensitiveTransaction: true,
        ),
      );
    } on PlatformException {
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Fingerprint available?
  static Future<bool> hasFingerprint() async {
    final biometrics =
        await getAvailableBiometrics();

    return biometrics.contains(
      BiometricType.fingerprint,
    );
  }

  /// Face Unlock available?
  static Future<bool> hasFaceUnlock() async {
    final biometrics =
        await getAvailableBiometrics();

    return biometrics.contains(
            BiometricType.face) ||
        biometrics.contains(
            BiometricType.strong);
  }
}