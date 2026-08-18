import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/api_service.dart';

enum SortOption { defaultSort, priceLowToHigh, priceHighToLow, highestRated }

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> _products = [];
  SortOption _selectedSort = SortOption.defaultSort;

  bool _isLoading = false;
  String? _error;

  SortOption get selectedSort => _selectedSort;

  List<Product> get products {
    final list = List<Product>.from(_products);
    switch (_selectedSort) {
      case SortOption.priceLowToHigh:
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceHighToLow:
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.highestRated:
        list.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case SortOption.defaultSort:
        break;
    }
    return list;
  }

  List<Product> get rawProducts => _products;

  List<Product> get trendingProducts {
    final list = List<Product>.from(_products);
    list.sort((a, b) => b.rating.compareTo(a.rating));
    return list.take(6).toList();
  }

  bool get isLoading => _isLoading;
  String? get error => _error;

  void setSortOption(SortOption option) {
    _selectedSort = option;
    notifyListeners();
  }

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;

    notifyListeners();

    try {
      _products = await _apiService.getProducts();
    } catch (e) {
      _error = 'Unable to load products';
    }

    _isLoading = false;

    notifyListeners();
  }

  Future<void> loadCategory(String category) async {
    _isLoading = true;
    _error = null;

    notifyListeners();

    try {
      _products = await _apiService.getProductsByCategory(
        category,
      );
    } catch (e) {
      _error = 'Unable to load category';
    }

    _isLoading = false;

    notifyListeners();
  }
}