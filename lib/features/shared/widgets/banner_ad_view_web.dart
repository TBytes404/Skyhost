import 'package:flutter/material.dart';
import 'package:google_adsense/experimental/ad_unit_widget.dart';

import '../../../core/config/ad_config.dart';

/// Web banner ad backed by the official `google_adsense` package.
class BannerAdView extends StatelessWidget {
  const BannerAdView({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 100),
      child: SizedBox(
        width: double.infinity,
        child: AdUnitWidget(
          configuration: AdUnitConfiguration.displayAdUnit(
            adSlot: AdConfig.webBannerAdSlot,
          ),
        ),
      ),
    );
  }
}
