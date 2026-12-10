import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';
  final http.Client _client;

  MealApi({http.Client? client}) : _client = client ?? http.Client();

  Future<Map<String, dynamic>> _getJson(String endpoint) async {
    final uri = Uri.parse('$baseUrl/$endpoint');
    final response = await _client.get(uri).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('The recipe service returned an error (${response.statusCode}).');
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw Exception('The recipe service returned an unexpected response.');
    }
    return decoded;
  }

  Future<List<Category>> fetchCategories() async {
    final data = await _getJson('categories.php');
    final list = data['categories'] as List<dynamic>? ?? [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(Category.fromJson)
        .toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _getJson('filter.php?c=${Uri.encodeQueryComponent(category)}');
    final list = data['meals'] as List<dynamic>? ?? [];
    return list.whereType<Map<String, dynamic>>().map(Meal.fromJson).toList();
  }

  Future<Meal?> fetchMealDetails(String id) async {
    final data = await _getJson('lookup.php?i=${Uri.encodeQueryComponent(id)}');
    final list = data['meals'] as List<dynamic>?;
    if (list == null || list.isEmpty || list.first is! Map<String, dynamic>) {
      return null;
    }
    return Meal.fromJson(list.first as Map<String, dynamic>);
  }

  Future<List<Meal>> searchMeals(String query) async {
    final data = await _getJson('search.php?s=${Uri.encodeQueryComponent(query)}');
    final list = data['meals'] as List<dynamic>? ?? [];
    return list.whereType<Map<String, dynamic>>().map(Meal.fromJson).toList();
  }

  Future<Meal?> fetchRandomMeal() async {
    final data = await _getJson('random.php');
    final list = data['meals'] as List<dynamic>?;
    if (list == null || list.isEmpty || list.first is! Map<String, dynamic>) {
      return null;
    }
    return Meal.fromJson(list.first as Map<String, dynamic>);
  }

  Future<List<Meal>> fetchMealsByArea(String area) async {
    final data = await _getJson('filter.php?a=${Uri.encodeQueryComponent(area)}');
    final list = data['meals'] as List<dynamic>? ?? [];
    return list.whereType<Map<String, dynamic>>().map(Meal.fromJson).toList();
  }

  void dispose() => _client.close();
}
