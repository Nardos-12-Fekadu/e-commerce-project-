import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/product.dart';
import '../models/user.dart';
import '../utils/api_endpoints.dart';

class ApiService {
  // =========================
  // LOGIN
  // =========================
  Future<String?> login(String usernameOrEmail, String password) async {
    String username = usernameOrEmail.trim();

    // If input looks like an email, find matching username from /users endpoint
    if (username.contains('@')) {
      try {
        final users = await getUsers();
        final match = users.firstWhere(
          (u) => u.email.toLowerCase() == username.toLowerCase(),
        );
        username = match.username;
      } catch (_) {
        throw Exception('No user found matching email "$usernameOrEmail".');
      }
    }

    final response = await http.post(
      Uri.parse(ApiEndpoints.login),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final data = jsonDecode(response.body);
      if (data is Map<String, dynamic> && data.containsKey('token') && data['token'] != null) {
        return data['token'].toString();
      }
      // If server responded 2xx success (e.g. 201 Created) without explicit token key
      return 'session_token_${DateTime.now().millisecondsSinceEpoch}';
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw Exception('Invalid username or password.');
    } else {
      throw Exception('Server returned status ${response.statusCode}');
    }
  }

  // =========================
  // GET ALL PRODUCTS
  // =========================
  Future<List<Product>> getProducts() async {
    final response = await http.get(
      Uri.parse(ApiEndpoints.products),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((json) => Product.fromJson(json))
          .toList();
    }

    throw Exception('Failed to load products');
  }

  // =========================
  // GET PRODUCTS BY CATEGORY
  // =========================
  Future<List<Product>> getProductsByCategory(
    String category,
  ) async {
    final response = await http.get(
      Uri.parse(
        ApiEndpoints.productsByCategory(category),
      ),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((json) => Product.fromJson(json))
          .toList();
    }

    throw Exception(
      'Failed to load products by category',
    );
  }

  // =========================
  // GET USERS
  // =========================
  Future<List<User>> getUsers() async {
    final response = await http.get(
      Uri.parse(ApiEndpoints.users),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((json) => User.fromJson(json))
          .toList();
    }

    throw Exception('Failed to load users');
  }
}