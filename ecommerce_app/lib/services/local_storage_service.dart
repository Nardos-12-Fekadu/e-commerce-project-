import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String tokenKey = 'token';
  static const String cartKey = 'cart';

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(tokenKey, token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(tokenKey);
  }

  Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(tokenKey);
  }

  Future<void> saveCart(List<Map<String, dynamic>> cart) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      cartKey,
      jsonEncode(cart),
    );
  }

  Future<List<dynamic>> getCart() async {
    final prefs = await SharedPreferences.getInstance();

    final String? data = prefs.getString(cartKey);

    if (data == null) {
      return [];
    }

    return jsonDecode(data);
  }

  Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(cartKey);
  }

  static const String wishlistKey = 'wishlist';
  static const String darkModeKey = 'isDarkMode';

  Future<void> saveWishlist(List<int> wishlistIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      wishlistKey,
      wishlistIds.map((id) => id.toString()).toList(),
    );
  }

  Future<List<int>> getWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? data = prefs.getStringList(wishlistKey);
    if (data == null) return [];
    return data.map((id) => int.tryParse(id) ?? 0).where((id) => id != 0).toList();
  }

  Future<void> saveDarkMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(darkModeKey, isDark);
  }

  Future<bool> isDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(darkModeKey) ?? false;
  }
}