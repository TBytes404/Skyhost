import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../config/ad_config.dart';

Future<void> initializeAds() async {
  if (!AdConfig.showAds || !AdConfig.isMobileSupported) return;
  await MobileAds.instance.initialize();
}
