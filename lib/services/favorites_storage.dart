import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

/// Saves favorite meals on the device with shared_preferences.
///
/// shared_preferences can only store simple types (String, int, bool,
/// List<String>...). So each Meal is turned into a JSON string, and all
/// favorites are stored together as a List<String> under one key.
class FavoritesStorage {
  static const String _key = 'favorite_meals';

  /// Number of saved favorites. Widgets that listen to it rebuild when it changes.
  static final ValueNotifier<int> count = ValueNotifier<int>(0);

  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    count.value = saved.length;
    return saved.map((text) => Meal.fromJson(jsonDecode(text))).toList();
  }

  Future<bool> isFavorite(String mealId) async {
    final favorites = await getFavorites();
    return favorites.any((meal) => meal.id == mealId);
  }

  Future<void> addFavorite(Meal meal) async {
    final favorites = await getFavorites();
    if (favorites.any((m) => m.id == meal.id)) return; // already saved
    favorites.add(meal);
    await _save(favorites);
  }

  Future<void> removeFavorite(String mealId) async {
    final favorites = await getFavorites();
    favorites.removeWhere((meal) => meal.id == mealId);
    await _save(favorites);
  }

  Future<void> _save(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> texts =
        meals.map((meal) => jsonEncode(meal.toJson())).toList();
    await prefs.setStringList(_key, texts);
    count.value = texts.length;
  }
}
