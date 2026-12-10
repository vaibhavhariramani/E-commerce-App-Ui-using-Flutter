import 'package:flutter/foundation.dart';

import 'product.dart';

/// One line in the cart: a product and how many of it.
class CartLine {
  final Product product;
  final int quantity;
  const CartLine(this.product, this.quantity);
}

/// Shopping cart state, shared through Provider.
///
/// Money is summed in cents so totals never show floating-point noise
/// such as 109.94999999999999.
class Cart extends ChangeNotifier {
  final Map<int, CartLine> _lines = {};

  List<CartLine> get lines => List.unmodifiable(_lines.values);

  /// Number of items, counting quantities.
  int get count => _lines.values.fold(0, (n, l) => n + l.quantity);

  int quantityOf(Product p) => _lines[p.id]?.quantity ?? 0;

  double get totalPrice =>
      _lines.values.fold<int>(0, (c, l) => c + (l.product.price * 100).round() * l.quantity) / 100;

  void add(Product p) {
    _lines[p.id] = CartLine(p, quantityOf(p) + 1);
    notifyListeners();
  }

  /// Removes one of [p]; the line disappears when it reaches zero.
  void removeOne(Product p) {
    final q = quantityOf(p);
    if (q <= 1) {
      _lines.remove(p.id);
    } else {
      _lines[p.id] = CartLine(p, q - 1);
    }
    notifyListeners();
  }

  void removeAll(Product p) {
    _lines.remove(p.id);
    notifyListeners();
  }
}
