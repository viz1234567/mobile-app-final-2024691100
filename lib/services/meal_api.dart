import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

/// All calls to TheMealDB API are in this class.
/// Widgets never call http directly; they call these methods.
class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Sends a GET request and returns the decoded JSON.
  /// Throws an Exception with a readable message if something goes wrong.
  Future<Map<String, dynamic>> _get(String path) async {
    http.Response response;
    try {
      response = await http
          .get(Uri.parse('$baseUrl/$path'))
          .timeout(const Duration(seconds: 10));
    } catch (e) {
      // No internet, DNS error, or timeout.
      throw Exception('Could not connect. Please check your internet connection.');
    }

    if (response.statusCode != 200) {
      throw Exception('Server error (code ${response.statusCode}). Please try again.');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  /// The API returns {"meals": null} when nothing is found,
  /// so we must check for null before using the list.
  List<Meal> _parseMeals(Map<String, dynamic> data) {
    final List? list = data['meals'];
    if (list == null) return [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  /// Home screen: all categories.
  Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');
    final List? list = data['categories'];
    if (list == null) return [];
    return list.map((json) => Category.fromJson(json)).toList();
  }

  /// Meal list screen: meals in one category (only id, name, thumbnail).
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _get('filter.php?c=${Uri.encodeComponent(category)}');
    return _parseMeals(data);
  }

  /// Detail screen: full information about one meal.
  /// Returns null if the meal does not exist.
  Future<Meal?> fetchMealDetail(String id) async {
    final data = await _get('lookup.php?i=$id');
    final meals = _parseMeals(data);
    return meals.isEmpty ? null : meals.first;
  }

  /// Search screen: meals whose name matches the query.
  Future<List<Meal>> searchMeals(String query) async {
    final data = await _get('search.php?s=${Uri.encodeComponent(query)}');
    return _parseMeals(data);
  }

  /// Bonus: one random meal.
  Future<Meal?> fetchRandomMeal() async {
    final data = await _get('random.php');
    final meals = _parseMeals(data);
    return meals.isEmpty ? null : meals.first;
  }
}
