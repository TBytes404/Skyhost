import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Displays a network image, trimming stray whitespace from the URL and using
/// an HTML <img> element on web so images render even when the remote bucket
/// does not send CORS headers.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage(
    this.url, {
    super.key,
    this.fit = BoxFit.cover,
    this.errorBuilder,
  });

  final String url;
  final BoxFit fit;
  final WidgetBuilder? errorBuilder;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url.trim(),
      fit: fit,
      webHtmlElementStrategy: kIsWeb
          ? WebHtmlElementStrategy.prefer
          : WebHtmlElementStrategy.never,
      errorBuilder: (context, error, stackTrace) =>
          errorBuilder?.call(context) ?? const SizedBox.shrink(),
    );
  }
}
