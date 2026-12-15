import 'package:flutter/material.dart';

import '../models/product.dart';
import 'product_image.dart';
import '../screens/product_screen.dart';
import '../theme.dart';

/// Grid tile: image on white, title, rating and price.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => ProductScreen(product: product)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Hero(
                  tag: 'product-${product.id}',
                  child: ProductImage(product.image),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: t.bodyMedium),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: Text(money(product.price),
                            maxLines: 1,
                            overflow: TextOverflow.fade,
                            softWrap: false,
                            style: t.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: scheme.primary)),
                      ),
                      Icon(Icons.star_rounded, size: 16, color: Colors.amber.shade600),
                      Text(product.rating.toStringAsFixed(1), style: t.labelMedium),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
