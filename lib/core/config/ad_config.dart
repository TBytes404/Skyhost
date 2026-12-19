import 'package:flutter/foundation.dart';

class AdConfig {
  static const bool showAds = true;

  /// Ads are only supported on Android and iOS (not web/desktop).
  static bool get isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  static String get bannerAdUnitId {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'ca-app-pub-3940256099942544/6300978111'; // Android test ID
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return 'ca-app-pub-3940256099942544/2934735716'; // iOS test ID
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }
}
