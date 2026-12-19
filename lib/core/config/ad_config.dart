import 'package:flutter/foundation.dart';

class AdConfig {
  static const bool showAds = true;

  /// Native mobile ads are supported on Android and iOS via
  /// `google_mobile_ads`.
  static bool get isMobileSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// Web ads are supported via `google_adsense`.
  static bool get isWebSupported => kIsWeb;

  /// Ads are supported on Android, iOS, and Flutter Web (not desktop).
  static bool get isSupported => isMobileSupported || isWebSupported;

  static String get bannerAdUnitId {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'ca-app-pub-3940256099942544/6300978111'; // Android test ID
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return 'ca-app-pub-3940256099942544/2934735716'; // iOS test ID
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  /// AdSense publisher ID, numbers only (without the `ca-pub-` prefix).
  ///
  /// Defaults to a placeholder; override at build/run time with:
  /// `--dart-define=ADSENSE_PUBLISHER_ID=<your-publisher-id>`
  static const String webAdSensePublisherId = String.fromEnvironment(
    'ADSENSE_PUBLISHER_ID',
    defaultValue: '0123456789012345',
  );

  /// AdSense display ad unit slot ID for the web banner ad.
  ///
  /// Defaults to a placeholder; override at build/run time with:
  /// `--dart-define=ADSENSE_BANNER_AD_SLOT=<your-ad-slot>`
  static const String webBannerAdSlot = String.fromEnvironment(
    'ADSENSE_BANNER_AD_SLOT',
    defaultValue: '1234567890',
  );
}
