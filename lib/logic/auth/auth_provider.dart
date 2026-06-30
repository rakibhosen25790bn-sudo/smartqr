import 'package:flutter/material.dart';

import '../../data/repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository authRepository;

  AuthProvider({
    required this.authRepository,
  });

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  String? _userId;

  String? get userId => _userId;

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  // ==========================
  // Initialize
  // ==========================

  Future<void> initialize() async {
    _isLoggedIn =
        await authRepository.isLoggedIn();

    _userId =
        await authRepository.getCurrentUserId();

    notifyListeners();
  }

  // ==========================
  // Login
  // ==========================

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);

      await authRepository.login(
        email: email,
        password: password,
      );

      _isLoggedIn = true;

      _userId =
          await authRepository.getCurrentUserId();

      _errorMessage = null;

      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      notifyListeners();

      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Register
  // ==========================

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);

      await authRepository.register(
        name: name,
        email: email,
        password: password,
      );

      _isLoggedIn = true;

      _userId =
          await authRepository.getCurrentUserId();

      _errorMessage = null;

      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();

      notifyListeners();

      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Forgot Password
  // ==========================

  Future<void> forgotPassword(
    String email,
  ) async {
    try {
      _setLoading(true);

      await authRepository
          .forgotPassword(email);

      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // ==========================
  // Logout
  // ==========================

  Future<void> logout() async {
    try {
      _setLoading(true);

      await authRepository.logout();

      _isLoggedIn = false;
      _userId = null;
      _errorMessage = null;

      notifyListeners();
    } finally {
      _setLoading(false);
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