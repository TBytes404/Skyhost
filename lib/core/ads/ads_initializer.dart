import 'ads_initializer_mobile.dart'
    if (dart.library.js_interop) 'ads_initializer_web.dart'
    as impl;

/// Initializes the ad SDK for the current platform.
///
/// Uses `google_mobile_ads` on Android/iOS and `google_adsense` on web.
/// Does nothing on unsupported platforms or when ads are disabled.
Future<void> initializeAds() => impl.initializeAds();
