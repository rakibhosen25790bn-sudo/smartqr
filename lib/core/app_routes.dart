import 'package:flutter/material.dart';

import '../presentation/screens/auth/auth_gate.dart';
import '../presentation/screens/auth/email_verification_screen.dart';
import '../presentation/screens/auth/forgot_password_screen.dart';
import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/auth/register_screen.dart';
import '../presentation/screens/home/home_shell.dart';
import '../presentation/screens/mode1/features/favorites_screen.dart';
import '../presentation/screens/mode1/features/recent_screen.dart';
import '../presentation/screens/mode1/features/storage_analysis_screen.dart';
import '../presentation/screens/mode1/features/trash_screen.dart';
import '../presentation/screens/mode1/viewer/file_viewer_screen.dart';
import '../presentation/screens/mode1/viewer/qr_details_screen.dart';
import '../presentation/screens/profile/my_account_screen.dart';
import '../presentation/screens/profile/qr_save/mode1_qr_save_list.dart';
import '../presentation/screens/profile/qr_save/mode2_qr_save_list.dart';
import '../presentation/screens/profile/qr_save/mode3_qr_save_list.dart';
import '../presentation/screens/profile/qr_save/qr_save_screen.dart';
import '../presentation/screens/profile/settings/language_screen.dart';
import '../presentation/screens/profile/settings/privacy_policy_screen.dart';
import '../presentation/screens/profile/settings/security_screen.dart';
import '../presentation/screens/profile/settings/settings_screen.dart';
import '../presentation/screens/profile/settings/storage_location_screen.dart';
import '../presentation/screens/profile/settings/support_screen.dart';
import '../presentation/screens/profile/settings/terms_screen.dart';
import '../presentation/screens/profile/subscription_screen.dart';
import '../presentation/screens/scanner/content_open_screen.dart';
import '../presentation/screens/scanner/scan_history_screen.dart';
import '../presentation/screens/scanner/scan_preview_screen.dart';
import '../presentation/screens/splash/splash_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const authGate = '/auth-gate';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const emailVerification = '/email-verification';
  static const home = '/home';
  static const myAccount = '/profile/account';
  static const subscription = '/profile/subscription';
  static const qrSave = '/profile/qr-save';
  static const mode1QrSaveList = '/profile/qr-save/mode1';
  static const mode2QrSaveList = '/profile/qr-save/mode2';
  static const mode3QrSaveList = '/profile/qr-save/mode3';
  static const settings = '/profile/settings';
  static const security = '/profile/settings/security';
  static const storageLocation = '/profile/settings/storage-location';
  static const language = '/profile/settings/language';
  static const privacyPolicy = '/profile/settings/privacy';
  static const terms = '/profile/settings/terms';
  static const support = '/profile/settings/support';
  static const favorites = '/mode1/favorites';
  static const recent = '/mode1/recent';
  static const trash = '/mode1/trash';
  static const storageAnalysis = '/mode1/storage-analysis';
  static const qrDetails = '/qr-details';
  static const fileViewer = '/file-viewer';
  static const scanPreview = '/scan-preview';
  static const contentOpen = '/content-open';
  static const scanHistory = '/scan-history';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _page(const SplashScreen(), settings);
      case authGate:
        return _page(const AuthGate(), settings);
      case login:
        return _page(const LoginScreen(), settings);
      case register:
        return _page(const RegisterScreen(), settings);
      case forgotPassword:
        return _page(const ForgotPasswordScreen(), settings);
      case emailVerification:
        return _page(const EmailVerificationScreen(), settings);
      case home:
        return _page(const HomeShell(), settings);
      case myAccount:
        return _page(const MyAccountScreen(), settings);
      case subscription:
        return _page(const SubscriptionScreen(), settings);
      case qrSave:
        return _page(const QrSaveScreen(), settings);
      case mode1QrSaveList:
        return _page(const Mode1QrSaveListScreen(), settings);
      case mode2QrSaveList:
        return _page(const Mode2QrSaveListScreen(), settings);
      case mode3QrSaveList:
        return _page(const Mode3QrSaveListScreen(), settings);
      case AppRoutes.settings:
        return _page(const SettingsScreen(), settings);
      case security:
        return _page(const SecurityScreen(), settings);
      case storageLocation:
        return _page(const StorageLocationScreen(), settings);
      case language:
        return _page(const LanguageScreen(), settings);
      case privacyPolicy:
        return _page(const PrivacyPolicyScreen(), settings);
      case terms:
        return _page(const TermsScreen(), settings);
      case support:
        return _page(const SupportScreen(), settings);
      case favorites:
        return _page(const FavoritesScreen(), settings);
      case recent:
        return _page(const RecentScreen(), settings);
      case trash:
        return _page(const TrashScreen(), settings);
      case storageAnalysis:
        return _page(const StorageAnalysisScreen(), settings);
      case qrDetails:
        return _page(QrDetailsScreen(args: settings.arguments), settings);
      case fileViewer:
        return _page(FileViewerScreen(args: settings.arguments), settings);
      case scanPreview:
        return _page(ScanPreviewScreen(args: settings.arguments), settings);
      case contentOpen:
        return _page(ContentOpenScreen(args: settings.arguments), settings);
      case scanHistory:
        return _page(const ScanHistoryScreen(), settings);
      default:
        return _page(const SplashScreen(), settings);
    }
  }

  static MaterialPageRoute<dynamic> _page(Widget child, RouteSettings settings) {
    return MaterialPageRoute(
      settings: settings,
      builder: (_) => child,
    );
  }
}
