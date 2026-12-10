import 'dart:convert';

import 'package:app/main.dart';
import 'package:app/models/cart.dart';
import 'package:app/models/product.dart';
import 'package:app/services/product_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const _products = [
  {
    'id': 1,
    'title': 'Canvas Backpack',
    'price': 109.95,
    'description': 'Fits a 15 inch laptop.',
    'category': 'bags',
    'image': 'https://example.invalid/1.png',
    'rating': {'rate': 3.9, 'count': 120},
  },
  {
    'id': 2,
    'title': 'Cotton T-Shirt',
    'price': 22.3,
    'description': 'Slim fit.',
    'category': 'clothing',
    'image': 'https://example.invalid/2.png',
    'rating': {'rate': 4.1, 'count': 259},
  },
];

ProductApi _fakeApi({int status = 200}) => ProductApi(
      client: MockClient((_) async => http.Response(jsonEncode(_products), status)),
      url: 'https://example.invalid/products',
    );

void main() {
  group('Cart', () {
    final a = Product.fromJson(_products[0]);
    final b = Product.fromJson(_products[1]);

    test('counts quantities and totals without float noise', () {
      final cart = Cart()
        ..add(a)
        ..add(b)
        ..add(b);
      expect(cart.count, 3);
      expect(cart.lines.length, 2);
      expect(cart.totalPrice, 154.55);
    });

    test('removeOne drops the line at zero', () {
      final cart = Cart()
        ..add(a)
        ..removeOne(a);
      expect(cart.lines, isEmpty);
      expect(cart.totalPrice, 0);
    });
  });

  test('ProductApi parses products and reports HTTP errors', () async {
    final list = await _fakeApi().fetchProducts();
    expect(list.map((p) => p.title), ['Canvas Backpack', 'Cotton T-Shirt']);
    expect(list.first.ratingCount, 120);
    expect(_fakeApi(status: 503).fetchProducts(), throwsA(isA<ProductApiException>()));
  });

  testWidgets('shows the catalogue and filters by category', (tester) async {
    await tester.pumpWidget(VigilanteApp(api: _fakeApi()));
    await tester.pumpAndSettle();

    expect(find.text('Vigilante'), findsOneWidget);
    expect(find.text('Canvas Backpack'), findsOneWidget);
    expect(find.text('Cotton T-Shirt'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Clothing'));
    await tester.pumpAndSettle();
    expect(find.text('Canvas Backpack'), findsNothing);
    expect(find.text('Cotton T-Shirt'), findsOneWidget);
  });
}
