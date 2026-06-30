import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;
  late Map<String, String> _localizedStrings;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const supportedLocales = [
    Locale('bn'),
    Locale('en'),
    Locale('hi'),
  ];

  Future<bool> load() async {
    final jsonString = await rootBundle.loadString(
      'assets/l10n/${locale.languageCode}.json',
    );
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    _localizedStrings =
        jsonMap.map((key, value) => MapEntry(key, value.toString()));
    return true;
  }

  String translate(String key) {
    return _localizedStrings[key] ?? key;
  }

  String get appName => translate('app_name');
  String get mode1 => translate('mode_1');
  String get mode2 => translate('mode_2');
  String get mode3 => translate('mode_3');
  String get profile => translate('profile');
  String get qrScanner => translate('qr_scanner');
  String get login => translate('login');
  String get register => translate('register');
  String get email => translate('email');
  String get password => translate('password');
  String get forgotPassword => translate('forgot_password');
  String get continueWithGoogle => translate('continue_with_google');
  String get continueWithApple => translate('continue_with_apple');
  String get appleSignInUnavailable => translate('apple_sign_in_unavailable');
  String get orDivider => translate('or_divider');
  String get logout => translate('logout');
  String get logoutConfirm => translate('logout_confirm');
  String get cancel => translate('cancel');
  String get confirm => translate('confirm');
  String get save => translate('save');
  String get delete => translate('delete');
  String get share => translate('share');
  String get edit => translate('edit');
  String get open => translate('open');
  String get copy => translate('copy');
  String get search => translate('search');
  String get settings => translate('settings');
  String get security => translate('security');
  String get language => translate('language');
  String get privacyPolicy => translate('privacy_policy');
  String get termsConditions => translate('terms_conditions');
  String get support => translate('support');
  String get subscription => translate('subscription');
  String get qrSave => translate('qr_save');
  String get myAccount => translate('my_account');
  String get freeUser => translate('free_user');
  String get premiumUser => translate('premium_user');
  String get upgradePremium => translate('upgrade_premium');
  String get renewSubscription => translate('renew_subscription');
  String get mode3Locked => translate('mode_3_locked');
  String get offlineBanner => translate('offline_banner');
  String get onlineBanner => translate('online_banner');
  String get uploading => translate('uploading');
  String get uploadFailed => translate('upload_failed');
  String get synced => translate('synced');
  String get pendingSync => translate('pending_sync');
  String get waitingConnection => translate('waiting_connection');
  String get storageLimitReached => translate('storage_limit_reached');
  String get preview => translate('preview');
  String get view => translate('view');
  String get flash => translate('flash');
  String get gallery => translate('gallery');
  String get scanHistory => translate('scan_history');
  String get alreadySaved => translate('already_saved');
  String get changePassword => translate('change_password');
  String get biometricLock => translate('biometric_lock');
  String get appLock => translate('app_lock');
  String get autoLockTimer => translate('auto_lock_timer');
  String get storageLocation => translate('storage_location');
  String get internalStorage => translate('internal_storage');
  String get sdCard => translate('sd_card');
  String get bangla => translate('bangla');
  String get english => translate('english');
  String get hindi => translate('hindi');
  String get autoDetect => translate('auto_detect');
  String get fullName => translate('full_name');
  String get username => translate('username');
  String get phoneNumber => translate('phone_number');
  String get aboutMe => translate('about_me');
  String get accountType => translate('account_type');
  String get memberSince => translate('member_since');
  String get totalQrCreated => translate('total_qr_created');
  String get totalQrSaved => translate('total_qr_saved');
  String get storageUsed => translate('storage_used');
  String get favorites => translate('favorites');
  String get recent => translate('recent');
  String get trash => translate('trash');
  String get restore => translate('restore');
  String get permanentDelete => translate('permanent_delete');
  String get duplicate => translate('duplicate');
  String get exportGallery => translate('export_gallery');
  String get addText => translate('add_text');
  String get addLink => translate('add_link');
  String get addPhoto => translate('add_photo');
  String get addVideo => translate('add_video');
  String get addAudio => translate('add_audio');
  String get addDocument => translate('add_document');
  String get addFile => translate('add_file');
  String get addFolder => translate('add_folder');
  String get retry => translate('retry');
  String get loading => translate('loading');
  String get noInternet => translate('no_internet');
  String get loginRequired => translate('login_required');
  String get verified => translate('verified');
  String get warning => translate('warning');
  String get suspiciousLink => translate('suspicious_link');
  String get logoutAllDevices => translate('logout_all_devices');
  String get currentPlan => translate('current_plan');
  String get freePlan => translate('free_plan');
  String get premiumPlan => translate('premium_plan');
  String get paymentHistory => translate('payment_history');
  String get cancelSubscription => translate('cancel_subscription');
  String get paymentSupport => translate('payment_support');
  String get helpCenter => translate('help_center');
  String get reportProblem => translate('report_problem');
  String get featureRequest => translate('feature_request');
  String get contactSupport => translate('contact_support');
  String get appGuide => translate('app_guide');
  String get mode1QrList => translate('mode_1_qr_list');
  String get mode2QrList => translate('mode_2_qr_list');
  String get mode3QrList => translate('mode_3_qr_list');
  String get storageAnalysis => translate('storage_analysis');
  String get createdDate => translate('created_date');
  String get lastUpdated => translate('last_updated');
  String get size => translate('size');
  String get title => translate('title');
  String get type => translate('type');
  String get selectModeSave => translate('select_mode_save');
  String get cannotEditOthersQr => translate('cannot_edit_others_qr');
  String get emailVerification => translate('email_verification');
  String get verifyEmailMessage => translate('verify_email_message');
  String get resendEmail => translate('resend_email');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['bn', 'en', 'hi'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
