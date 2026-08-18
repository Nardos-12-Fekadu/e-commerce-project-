import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../services/local_storage_service.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final LocalStorageService _storage = LocalStorageService();

  bool _isLoading = false;
  String? _token;
  String? _error;

  bool get isLoading => _isLoading;
  String? get token => _token;
  String? get error => _error;

  bool get isLoggedIn => _token != null;

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final token = await _apiService.login(
        username,
        password,
      );

      if (token == null || token.isEmpty) {
        _error = 'Invalid username or password';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _token = token;

      await _storage.saveToken(token);

      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      String msg = e.toString();
      if (msg.startsWith('Exception: ')) {
        msg = msg.replaceFirst('Exception: ', '');
      }
      _error = msg;

      _isLoading = false;
      notifyListeners();

      return false;
    }
  }

  Future<void> checkLogin() async {
    _token = await _storage.getToken();
    notifyListeners();
  }

  Future<void> logout() async {
    await _storage.removeToken();

    _token = null;

    notifyListeners();
  }
}