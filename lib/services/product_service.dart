import 'dart:convert';
import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';
import '../models/product.dart';

class ProductService {
  final String _endpoint = ApiConstants.productsEndpoint;

  // GET ALL PRODUCTS
  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(_endpoint));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((e) => Product.fromJson(e)).toList();
    }

    throw Exception('Failed to load products');
  }

  // CREATE PRODUCT
  Future<Product> createProduct(Product product) async {
    final response = await http.post(
      Uri.parse(_endpoint),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 201) {
      return Product.fromJson(jsonDecode(response.body));
    }

    throw Exception('Failed to create product');
  }

  // UPDATE PRODUCT
  Future<void> updateProduct(Product product) async {
    final response = await http.put(
      Uri.parse('$_endpoint/${product.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception('Update failed');
    }
  }

  // DELETE PRODUCT
  Future<void> deleteProduct(String id) async {
    final response = await http.delete(Uri.parse('$_endpoint/$id'));

    if (response.statusCode != 200) {
      throw Exception('Delete failed');
    }
  }
}
