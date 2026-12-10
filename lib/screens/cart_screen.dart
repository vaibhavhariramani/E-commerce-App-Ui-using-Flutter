import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart.dart';
import '../theme.dart';
import '../widgets/product_image.dart';

/// Cart lines with quantity steppers and a running total.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<Cart>();
    final t = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Cart (${cart.count})')),
      body: cart.lines.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.shopping_bag_outlined, size: 56),
                  const SizedBox(height: 12),
                  Text('Your cart is empty', style: t.titleMedium),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: cart.lines.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final line = cart.lines[i];
                final p = line.product;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          width: 72,
                          height: 72,
                          color: Colors.white,
                          padding: const EdgeInsets.all(8),
                          child: ProductImage(p.image),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(p.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 4),
                              Text(money(p.price), style: t.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Remove one',
                          onPressed: () => cart.removeOne(p),
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('${line.quantity}', style: t.titleMedium),
                        IconButton(
                          tooltip: 'Add one',
                          onPressed: () => cart.add(p),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: cart.lines.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Row(
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Total', style: t.labelMedium),
                        Text(money(cart.totalPrice), style: t.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                      ],
                    ),
                    const Spacer(),
                    FilledButton(
                      style: FilledButton.styleFrom(minimumSize: const Size(160, 52)),
                      // There is no checkout backend: this is a UI demo.
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Checkout is not part of this demo')),
                      ),
                      child: const Text('Checkout'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
