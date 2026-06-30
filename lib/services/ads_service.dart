import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdsService {
  AdsService._();
  static final AdsService instance = AdsService._();

  BannerAd? _bannerAd;
  InterstitialAd? _interstitialAd;
  bool _isInitialized = false;
  bool _isPremium = false;

  // Test Ad Unit IDs (replace with real IDs in production)
  static const String _bannerAdUnitId = 'ca-app-pub-3940256099942544/6300978111';
  static const String _interstitialAdUnitId = 'ca-app-pub-3940256099942544/1033173712';

  Future<void> initialize({bool isPremium = false}) async {
    if (_isInitialized) return;
    _isPremium = isPremium;
    
    // Don't initialize ads for premium users
    if (_isPremium) return;
    
    try {
      await MobileAds.instance.initialize();
      _isInitialized = true;
    } catch (_) {}
  }

  /// Update premium status
  void setPremiumStatus(bool isPremium) {
    _isPremium = isPremium;
    if (isPremium) {
      disposeAll();
    }
  }

  /// Create banner ad (only for free users)
  BannerAd? createBannerAd({String? adUnitId}) {
    if (!_isInitialized || _isPremium) return null;
    
    _bannerAd = BannerAd(
      adUnitId: adUnitId ?? _bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {},
        onAdFailedToLoad: (_, __) {},
      ),
    );
    _bannerAd!.load();
    return _bannerAd;
  }

  /// Load interstitial ad
  Future<void> loadInterstitialAd({String? adUnitId}) async {
    if (!_isInitialized || _isPremium) return;

    await InterstitialAd.load(
      adUnitId: adUnitId ?? _interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
        },
      ),
    );
  }

  /// Show interstitial ad
  Future<bool> showInterstitialAd() async {
    if (_interstitialAd == null || _isPremium) return false;

    await _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
      },
    );

    await _interstitialAd!.show();
    return true;
  }

  /// Check if user should see ads
  bool shouldShowAds() {
    return _isInitialized && !_isPremium;
  }

  void disposeBanner() {
    _bannerAd?.dispose();
    _bannerAd = null;
  }

  void disposeInterstitial() {
    _interstitialAd?.dispose();
    _interstitialAd = null;
  }

  void disposeAll() {
    disposeBanner();
    disposeInterstitial();
  }
}
