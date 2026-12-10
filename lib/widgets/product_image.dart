import 'package:flutter/material.dart';

/// Network product photo that degrades to an icon when it can't load.
class ProductImage extends StatelessWidget {
  const ProductImage(this.url, {super.key});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => const Center(
        child: Icon(Icons.image_not_supported_outlined, color: Colors.black26, size: 40),
      ),
    );
  }
}
