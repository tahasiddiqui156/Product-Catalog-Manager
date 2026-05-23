import 'package:flutter/foundation.dart';

import '../models/product.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _service = ProductService();

  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool get hasError => _errorMessage != null;

  List<Product> get products => _products;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  bool get isEmpty => !_isLoading && _products.isEmpty;

  // GET PRODUCTS
  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _service.fetchProducts();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ADD PRODUCT
  Future<void> addProduct(Product product) async {
    try {
      final newProduct = await _service.createProduct(product);

      _products.add(newProduct);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // UPDATE PRODUCT
  Future<void> updateProduct(Product product) async {
    try {
      await _service.updateProduct(product);

      final index = _products.indexWhere((p) => p.id == product.id);

      if (index != -1) {
        _products[index] = product;
      }

      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // DELETE PRODUCT
  Future<void> deleteProduct(String id) async {
    try {
      await _service.deleteProduct(id);

      _products.removeWhere((p) => p.id == id);

      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
}
