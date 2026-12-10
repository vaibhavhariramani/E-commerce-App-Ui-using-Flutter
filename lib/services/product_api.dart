import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

/// Where products come from. Override at build time with
/// `--dart-define=PRODUCTS_URL=https://your-api.example/products`.
const String productsUrl = String.fromEnvironment(
  'PRODUCTS_URL',
  defaultValue: 'https://fakestoreapi.com/products',
);

class ProductApi {
  ProductApi({http.Client? client, this.url = productsUrl}) : _client = client ?? http.Client();

  final http.Client _client;
  final String url;

  Future<List<Product>> fetchProducts() async {
    final response = await _client.get(Uri.parse(url));
    if (response.statusCode != 200) {
      throw ProductApiException('The store answered ${response.statusCode}.');
    }
    final list = json.decode(utf8.decode(response.bodyBytes)) as List<dynamic>;
    return list.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
  }
}

class ProductApiException implements Exception {
  ProductApiException(this.message);
  final String message;
  @override
  String toString() => message;
}
