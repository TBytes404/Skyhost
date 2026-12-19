import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/ad_config.dart';
import '../../account/providers/account_provider.dart';
import 'banner_ad_view_mobile.dart'
    if (dart.library.js_interop) 'banner_ad_view_web.dart'
    as ad_view;

class BannerAdWidget extends ConsumerWidget {
  const BannerAdWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPremium = ref.watch(isPremiumProvider);

    if (!AdConfig.showAds || !AdConfig.isSupported || isPremium) {
      return const SizedBox.shrink();
    }

    return const ad_view.BannerAdView();
  }
}
