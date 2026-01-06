import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../database/favorites_database.dart';

class FavoritesProvider extends ChangeNotifier {
  List<Meal> _favorites = [];

  List<Meal> get favorites => _favorites;

  FavoritesProvider() {
    _loadFavoritesFromDB();
  }

  // Load favorite meals from the database on app start
  Future<void> _loadFavoritesFromDB() async {
    _favorites = await FavoritesDatabase.instance.getFavorites();
    notifyListeners();
  }

  // Check if a meal is favorite
  bool isFavorite(Meal meal) {
    return _favorites.any((m) => m.id == meal.id);
  }

  // Add meal to favorites
  Future<void> addFavorite(Meal meal) async {
    await FavoritesDatabase.instance.addFavorite(meal);
    _favorites.add(meal);
    notifyListeners();
  }

  // Remove meal from favorites
  Future<void> removeFavorite(Meal meal) async {
    await FavoritesDatabase.instance.removeFavorite(meal.id);
    _favorites.removeWhere((m) => m.id == meal.id);
    notifyListeners();
  }

  // Toggle favorite
  Future<void> toggleFavorite(Meal meal) async {
    if (isFavorite(meal)) {
      await removeFavorite(meal);
    } else {
      await addFavorite(meal);
    }
  }
}
