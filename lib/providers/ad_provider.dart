import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../constants/app_constants.dart';

class AdState {
  final BannerAd? bannerAd;
  final bool isBannerAdLoaded;
  final bool isInterstitialAdLoaded;
  final InterstitialAd? interstitialAd;

  AdState({
    this.bannerAd,
    this.isBannerAdLoaded = false,
    this.isInterstitialAdLoaded = false,
    this.interstitialAd,
  });

  AdState copyWith({
    BannerAd? bannerAd,
    bool? isBannerAdLoaded,
    bool? isInterstitialAdLoaded,
    InterstitialAd? interstitialAd,
  }) {
    return AdState(
      bannerAd: bannerAd ?? this.bannerAd,
      isBannerAdLoaded: isBannerAdLoaded ?? this.isBannerAdLoaded,
      isInterstitialAdLoaded: isInterstitialAdLoaded ?? this.isInterstitialAdLoaded,
      interstitialAd: interstitialAd ?? this.interstitialAd,
    );
  }
}

class AdNotifier extends StateNotifier<AdState> {
  AdNotifier() : super(AdState()) {
    _loadBannerAd();
    _loadInterstitialAd();
  }

  void _loadBannerAd() {
    BannerAd bannerAd = BannerAd(
      adUnitId: AdMobConfig.bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          state = state.copyWith(bannerAd: ad as BannerAd, isBannerAdLoaded: true);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
        },
      ),
    );
    
    bannerAd.load();
  }

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: AdMobConfig.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          state = state.copyWith(interstitialAd: ad, isInterstitialAdLoaded: true);
        },
        onAdFailedToLoad: (error) {
          // Handle error
        },
      ),
    );
  }

  void showInterstitialAd() {
    if (state.isInterstitialAdLoaded && state.interstitialAd != null) {
      state.interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          state = state.copyWith(isInterstitialAdLoaded: false, interstitialAd: null);
          _loadInterstitialAd(); // Load next ad
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          state = state.copyWith(isInterstitialAdLoaded: false, interstitialAd: null);
          _loadInterstitialAd();
        },
      );
      
      state.interstitialAd!.show();
    }
  }

  @override
  void dispose() {
    state.bannerAd?.dispose();
    state.interstitialAd?.dispose();
    super.dispose();
  }
}

final adProvider = StateNotifierProvider<AdNotifier, AdState>((ref) {
  return AdNotifier();
});