import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  AuthService._();

  static final AuthService instance =
      AuthService._();

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  // ==========================
  // Current User
  // ==========================

  User? get currentUser =>
      _auth.currentUser;

  String? get currentUserId =>
      _auth.currentUser?.uid;

  String? get currentUserEmail =>
      _auth.currentUser?.email;

  // ==========================
  // Auth State
  // ==========================

  Stream<User?> get authStateChanges =>
      _auth.authStateChanges();

  // ==========================
  // Email Login
  // ==========================

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    return await _auth
        .signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // ==========================
  // Register
  // ==========================

  Future<UserCredential> register({
    required String email,
    required String password,
  }) async {
    return await _auth
        .createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // ==========================
  // Logout
  // ==========================

  Future<void> logout() async {
    await GoogleSignIn().signOut();
    await _auth.signOut();
  }

  // ==========================
  // Reset Password
  // ==========================

  Future<void> resetPassword(
    String email,
  ) async {
    await _auth.sendPasswordResetEmail(
      email: email,
    );
  }

  // ==========================
  // Google Sign In
  // ==========================

  Future<UserCredential?> signInWithGoogle()
      async {
    final googleUser =
        await GoogleSignIn().signIn();

    if (googleUser == null) {
      return null;
    }

    final googleAuth =
        await googleUser.authentication;

    final credential =
        GoogleAuthProvider.credential(
      accessToken:
          googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    return await _auth.signInWithCredential(
      credential,
    );
  }

  // ==========================
  // Delete Account
  // ==========================

  Future<void> deleteAccount() async {
    await _auth.currentUser?.delete();
  }

  // ==========================
  // Reload User
  // ==========================

  Future<void> reloadUser() async {
    await _auth.currentUser?.reload();
  }

  // ==========================
  // Email Verification
  // ==========================

  Future<void> sendEmailVerification()
      async {
    await _auth.currentUser
        ?.sendEmailVerification();
  }

  Future<bool> isEmailVerified()
      async {
    await _auth.currentUser?.reload();

    return _auth.currentUser
            ?.emailVerified ??
        false;
  }

  // ==========================
  // Logged In?
  // ==========================

  Future<bool> isLoggedIn() async {
    return _auth.currentUser != null;
  }
}