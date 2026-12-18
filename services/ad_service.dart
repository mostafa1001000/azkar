import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
class AdService {
  static BannerAd? _bannerAd;
  static bool _isBannerLoaded = false;
  static void loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-3940256099942544/6300978111',
      size: AdSize.banner,
      request: AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) { _isBannerLoaded = true; },
        onAdFailedToLoad: (ad, err) { ad.dispose(); },
      ),
    )..load();
  }
  static Widget bannerAdWidget() {
    if (!_isBannerLoaded || _bannerAd == null) {
      return Container(height: 50, color: Colors.grey[200], child: Center(child: Text('إعلان', style: TextStyle(color: Colors.grey))));
    }
    return Container(height: _bannerAd!.size.height.toDouble(), width: _bannerAd!.size.width.toDouble(), child: AdWidget(ad: _bannerAd!));
  }
}
