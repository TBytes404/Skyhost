import 'package:google_adsense/google_adsense.dart';

import '../config/ad_config.dart';

Future<void> initializeAds() async {
  if (!AdConfig.showAds || !AdConfig.isWebSupported) return;
  await adSense.initialize(AdConfig.webAdSensePublisherId);
}
