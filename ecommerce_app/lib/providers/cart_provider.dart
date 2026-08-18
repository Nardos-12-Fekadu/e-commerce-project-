import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/local_storage_service.dart';

class CartProvider extends ChangeNotifier {
  final LocalStorageService _storage = LocalStorageService();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount {
    int count = 0;

    for (final item in _items) {
      count += item.quantity;
    }

    return count;
  }

  double get total {
    double result = 0;

    for (final item in _items) {
      result += item.total;
    }

    return result;
  }

  void addToCart(Product product) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(
        CartItem(product: product),
      );
    }

    _saveCart();

    notifyListeners();
  }

  void increaseQuantity(int productId) {
    final index = _items.indexWhere(
      (item) => item.product.id == productId,
    );

    if (index >= 0) {
      _items[index].quantity++;

      _saveCart();

      notifyListeners();
    }
  }

  void decreaseQuantity(int productId) {
    final index = _items.indexWhere(
      (item) => item.product.id == productId,
    );

    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }

      _saveCart();

      notifyListeners();
    }
  }

  void removeFromCart(int productId) {
    _items.removeWhere(
      (item) => item.product.id == productId,
    );

    _saveCart();

    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _saveCart();
    notifyListeners();
  }

  Future<void> _saveCart() async {
    final data = _items
        .map((item) => item.toJson())
        .toList();

    await _storage.saveCart(data);
  }
}