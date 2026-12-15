import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart.dart';
import '../models/product.dart';
import '../widgets/product_image.dart';
import '../theme.dart';
import '../widgets/cart_button.dart';

/// Product details with an add-to-cart bar.
class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final inCart = context.watch<Cart>().quantityOf(product);

    return Scaffold(
      appBar: AppBar(actions: const [CartButton(), SizedBox(width: 8)]),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Container(
            height: 300,
            color: Colors.white,
            padding: const EdgeInsets.all(24),
            child: Hero(tag: 'product-${product.id}', child: ProductImage(product.image)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.category.toUpperCase(),
                    style: t.labelSmall?.copyWith(color: scheme.primary, letterSpacing: 1.2)),
                const SizedBox(height: 6),
                Text(product.title, style: t.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(money(product.price),
                        style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: scheme.primary)),
                    const Spacer(),
                    Icon(Icons.star_rounded, color: Colors.amber.shade600),
                    const SizedBox(width: 2),
                    Text('${product.rating.toStringAsFixed(1)}  (${product.ratingCount})', style: t.bodyMedium),
                  ],
                ),
                const SizedBox(height: 20),
                Text('About this item', style: t.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(product.description, style: t.bodyMedium?.copyWith(height: 1.5)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            onPressed: () {
              context.read<Cart>().add(product);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(const SnackBar(content: Text('Added to cart'), duration: Duration(seconds: 1)));
            },
            icon: const Icon(Icons.add_shopping_cart_rounded),
            label: Text(inCart == 0 ? 'Add to cart' : 'Add another ($inCart in cart)'),
          ),
        ),
      ),
    );
  }
}
