import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/local_storage_service.dart';

class WishlistProvider extends ChangeNotifier {
  final LocalStorageService _storage = LocalStorageService();
  final List<int> _wishlistIds = [];

  WishlistProvider() {
    _loadWishlist();
  }

  List<int> get wishlistIds => List.unmodifiable(_wishlistIds);

  Future<void> _loadWishlist() async {
    final ids = await _storage.getWishlist();
    _wishlistIds.clear();
    _wishlistIds.addAll(ids);
    notifyListeners();
  }

  bool isFavorite(int productId) {
    return _wishlistIds.contains(productId);
  }

  void toggleFavorite(int productId) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    _storage.saveWishlist(_wishlistIds);
    notifyListeners();
  }

  List<Product> filterWishlistProducts(List<Product> allProducts) {
    return allProducts.where((p) => _wishlistIds.contains(p.id)).toList();
  }
}
