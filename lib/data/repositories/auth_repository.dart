abstract class AuthRepository {
  /// Login
  Future<void> login({
    required String email,
    required String password,
  });

  /// Register
  Future<void> register({
    required String name,
    required String email,
    required String password,
  });

  /// Google Sign In
  Future<void> signInWithGoogle();

  /// Apple Sign In
  Future<void> signInWithApple();

  /// Forgot Password
  Future<void> forgotPassword(
    String email,
  );

  /// Logout
  Future<void> logout();

  /// Current User Id
  Future<String?> getCurrentUserId();

  /// Current User Email
  Future<String?> getCurrentUserEmail();

  /// Is User Logged In
  Future<bool> isLoggedIn();

  /// Delete Account
  Future<void> deleteAccount();

  /// Reload User
  Future<void> reloadUser();
}