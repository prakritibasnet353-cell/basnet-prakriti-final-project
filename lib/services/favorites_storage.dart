
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesStorage {
  static const String favoritesKey = 'favorite_meals';

  // Save favorite meals
  Future<void> saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> savedMeals = meals
        .map((meal) => jsonEncode(meal.toJson()))
        .toList();

    await prefs.setStringList(favoritesKey, savedMeals);
  }

  // Load favorite meals
  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> savedMeals =
        prefs.getStringList(favoritesKey) ?? [];

    return savedMeals.map((item) {
      return Meal.fromJson(jsonDecode(item));
    }).toList();
  }
}
