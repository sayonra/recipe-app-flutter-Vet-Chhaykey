import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/meal_model.dart';
import '../providers/favorites_provider.dart';

class MealDetailScreen extends StatelessWidget {
  final Meal meal;

  const MealDetailScreen({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isFavorite = favoritesProvider.isFavorite(meal);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          meal.meal,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Colors.deepOrange.shade50,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.deepOrange,
              ),
              onPressed: () {
                if (isFavorite) {
                  favoritesProvider.removeFavorite(meal);
                } else {
                  favoritesProvider.addFavorite(meal);
                }
              },
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Meal Image
            if (meal.mealThumb != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  meal.mealThumb!,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 16),

            // Category & Area Chips
            Row(
              children: [
                if (meal.category != null)
                  Chip(
                    label: Text(meal.category!),
                    backgroundColor: Colors.deepOrange.shade100,
                  ),
                if (meal.area != null) ...[
                  const SizedBox(width: 8),
                  Chip(
                    label: Text(meal.area!),
                    backgroundColor: Colors.deepOrange.shade50,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 20),

            // Instructions
            if (meal.instructions != null && meal.instructions!.isNotEmpty)
              _buildSection(
                title: "Instructions",
                content: meal.instructions!,
              ),

            // Ingredients
            if (meal.ingredients != null && meal.ingredients!.isNotEmpty)
              _buildSection(
                title: "Ingredients",
                contentWidget: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: meal.ingredients!
                      .map(
                        (ing) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Text(
                            "- ${ing.ingredient}: ${ing.measure}",
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),

            // Tags
            if (meal.tags != null && meal.tags!.isNotEmpty)
              _buildSection(
                title: "Tags",
                contentWidget: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: meal.tags!.split(',').map((tag) {
                    return Chip(
                      label: Text(tag),
                      backgroundColor: Colors.orange.shade50,
                    );
                  }).toList(),
                ),
              ),

            // YouTube
            if (meal.youtube != null && meal.youtube!.isNotEmpty)
              _buildSection(
                title: "YouTube Tutorial",
                contentWidget: GestureDetector(
                  onTap: () {
                    // TODO: Launch URL
                  },
                  child: Text(
                    meal.youtube!,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),

            // Source
            if (meal.source != null && meal.source!.isNotEmpty)
              _buildSection(
                title: "Source",
                contentWidget: GestureDetector(
                  onTap: () {
                    // TODO: Launch URL
                  },
                  child: Text(
                    meal.source!,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Helper to build a section with optional widget
  Widget _buildSection({required String title, String? content, Widget? contentWidget}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.deepOrange,
            ),
          ),
          const SizedBox(height: 8),
          contentWidget ??
              Text(
                content ?? '',
                style: const TextStyle(fontSize: 16),
              ),
        ],
      ),
    );
  }
}
