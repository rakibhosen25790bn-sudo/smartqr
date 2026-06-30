import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdsService {
  AdsService._();

  static final AdsService instance = AdsService._();

  BannerAd? _bannerAd;
  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;

  bool isBannerLoaded = false;
  bool isInterstitialLoaded = false;
  bool isRewardedLoaded = false;

  // =========================
  // Test Ad IDs
  // Replace with real IDs
  // =========================

  static String get bannerAdUnitId {
    if (kDebugMode) {
      return 'ca-app-pub-3940256099942544/6300978111';
    }
    return 'YOUR_BANNER_AD_UNIT_ID';
  }

  static String get interstitialAdUnitId {
    if (kDebugMode) {
      return 'ca-app-pub-3940256099942544/1033173712';
    }
    return 'YOUR_INTERSTITIAL_AD_UNIT_ID';
  }

  static String get rewardedAdUnitId {
    if (kDebugMode) {
      return 'ca-app-pub-3940256099942544/5224354917';
    }
    return 'YOUR_REWARDED_AD_UNIT_ID';
  }

  // =========================
  // Initialize Ads
  // =========================

  Future<void> initialize() async {
    await MobileAds.instance.initialize();
  }

  // =========================
  // Banner Ad
  // =========================

  void loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: bannerAdUnitId,
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (_) {
          isBannerLoaded = true;
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          isBannerLoaded = false;
        },
      ),
    );

    _bannerAd?.load();
  }

  BannerAd? get bannerAd => _bannerAd;

  // =========================
  // Interstitial Ad
  // =========================

  Future<void> loadInterstitialAd() async {
    await InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          isInterstitialLoaded = true;
        },
        onAdFailedToLoad: (error) {
          isInterstitialLoaded = false;
        },
      ),
    );
  }

  void showInterstitialAd() {
    if (_interstitialAd == null) return;

    _interstitialAd!.show();

    _interstitialAd = null;
    isInterstitialLoaded = false;

    loadInterstitialAd();
  }

  // =========================
  // Rewarded Ad
  // =========================

  Future<void> loadRewardedAd() async {
    await RewardedAd.load(
      adUnitId: rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback:
          RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          isRewardedLoaded = true;
        },
        onAdFailedToLoad: (error) {
          isRewardedLoaded = false;
        },
      ),
    );
  }

  void showRewardedAd({
    required VoidCallback onRewardEarned,
  }) {
    if (_rewardedAd == null) return;

    _rewardedAd!.show(
      onUserEarnedReward: (_, reward) {
        onRewardEarned();
      },
    );

    _rewardedAd = null;
    isRewardedLoaded = false;

    loadRewardedAd();
  }

  // =========================
  // Dispose
  // =========================

  void dispose() {
    _bannerAd?.dispose();
    _interstitialAd?.dispose();
    _rewardedAd?.dispose();
  }
}