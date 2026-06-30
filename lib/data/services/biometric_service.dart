import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

class BiometricService {
  BiometricService._();

  static final BiometricService instance =
      BiometricService._();

  final LocalAuthentication _auth =
      LocalAuthentication();

  // ==========================
  // Device Support
  // ==========================

  Future<bool> isSupported() async {
    try {
      return await _auth.isDeviceSupported();
    } catch (_) {
      return false;
    }
  }

  Future<bool> canCheckBiometrics() async {
    try {
      return await _auth.canCheckBiometrics;
    } catch (_) {
      return false;
    }
  }

  // ==========================
  // Available Biometrics
  // ==========================

  Future<List<BiometricType>>
      getAvailableBiometrics() async {
    try {
      return await _auth.getAvailableBiometrics();
    } catch (_) {
      return [];
    }
  }

  Future<bool> hasFingerprint() async {
    final biometrics =
        await getAvailableBiometrics();

    return biometrics.contains(
      BiometricType.fingerprint,
    );
  }

  Future<bool> hasFaceId() async {
    final biometrics =
        await getAvailableBiometrics();

    return biometrics.contains(
            BiometricType.face) ||
        biometrics.contains(
            BiometricType.strong);
  }

  // ==========================
  // Authentication
  // ==========================

  Future<bool> authenticate({
    String reason =
        'Authenticate to access SmartQr',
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

  // ==========================
  // Fingerprint Only
  // ==========================

  Future<bool> authenticateWithFingerprint()
      async {
    try {
      return await _auth.authenticate(
        localizedReason:
            'Verify fingerprint',
        options:
            const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } catch (_) {
      return false;
    }
  }

  // ==========================
  // Face Unlock
  // ==========================

  Future<bool> authenticateWithFaceId()
      async {
    try {
      return await _auth.authenticate(
        localizedReason:
            'Verify face identity',
        options:
            const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } catch (_) {
      return false;
    }
  }
}