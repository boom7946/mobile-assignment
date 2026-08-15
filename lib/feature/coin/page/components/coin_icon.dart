import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CoinIcon extends StatelessWidget {
  final String? url;
  final double size;

  const CoinIcon({super.key, required this.url, this.size = 40});

  @override
  Widget build(BuildContext context) {
    if (url == null || url!.isEmpty) {
      return _fallbackIcon();
    }

    final isSvg = url!.toLowerCase().endsWith('.svg');

    if (isSvg) {
      return SvgPicture.network(
        url!,
        width: size,
        height: size,
        placeholderBuilder: (_) => _loadingIcon(),
      );
    }

    return Image.network(
      url!,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => _fallbackIcon(),
    );
  }

  Widget _loadingIcon() {
    return SizedBox(
      width: size,
      height: size,
      child: const Center(child: CupertinoActivityIndicator()),
    );
  }

  Widget _fallbackIcon() {
    return SizedBox(
      width: size,
      height: size,
      child: const Icon(Icons.currency_bitcoin),
    );
  }
}
