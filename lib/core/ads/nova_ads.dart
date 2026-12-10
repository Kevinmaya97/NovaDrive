import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';

import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/nova_database.dart';

class NovaAds {
  NovaAds._();
  static final instance = NovaAds._();
  InterstitialAd? _interstitial;
  bool _loading = false;

  void preloadInterstitial() {
    if (kIsWeb || !Platform.isAndroid || _interstitial != null || _loading) {
      return;
    }
    _loading = true;
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712',
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitial = ad;
          _loading = false;
        },
        onAdFailedToLoad: (_) {
          _loading = false;
        },
      ),
    );
  }

  Future<void> showOnReportTransition(NovaDatabase db) async {
    final ad = _interstitial;
    if (ad == null) return;
    final prefs = await SharedPreferences.getInstance();
    final last = prefs.getInt('last_interstitial_ms') ?? 0;
    if (DateTime.now().millisecondsSinceEpoch - last <
        const Duration(hours: 24).inMilliseconds) {
      return;
    }
    final shifts = await db.select(db.shifts).get();
    if (shifts.any((s) => s.endedAt == null)) return;
    _interstitial = null;
    final done = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback<InterstitialAd>(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        if (!done.isCompleted) done.complete();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        if (!done.isCompleted) done.complete();
      },
    );
    await prefs.setInt(
      'last_interstitial_ms',
      DateTime.now().millisecondsSinceEpoch,
    );
    ad.show();
    await done.future;
    preloadInterstitial();
  }
}
