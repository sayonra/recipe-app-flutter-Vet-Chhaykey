import 'ingredient_model.dart';

class Meal {
  final String id;
  final String meal;
  final String? drinkAlternate;
  final String? category;
  final String? area;
  final String? instructions;
  final String? mealThumb;
  final String? tags;
  final String? youtube;
  final String? source;
  final List<Ingredient>? ingredients;

  Meal({
    required this.id,
    required this.meal,
    this.drinkAlternate,
    this.category,
    this.area,
    this.instructions,
    this.mealThumb,
    this.tags,
    this.youtube,
    this.source,
    this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    var ingredientsJson = json['ingredients'] as List<dynamic>?;
    List<Ingredient>? ingredientsList = ingredientsJson?.map((e) => Ingredient.fromJson(e)).toList();

    return Meal(
      id: json['id'].toString(),
      meal: json['meal'] ?? '',
      drinkAlternate: json['drinkAlternate'],
      category: json['category'],
      area: json['area'],
      instructions: json['instructions'],
      mealThumb: json['mealThumb'],
      tags: json['tags'],
      youtube: json['youtube'],
      source: json['source'],
      ingredients: ingredientsList,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'meal': meal,
        'drinkAlternate': drinkAlternate,
        'category': category,
        'area': area,
        'instructions': instructions,
        'mealThumb': mealThumb,
        'tags': tags,
        'youtube': youtube,
        'source': source,
        'ingredients': ingredients?.map((e) => e.toJson()).toList(),
      };
}
