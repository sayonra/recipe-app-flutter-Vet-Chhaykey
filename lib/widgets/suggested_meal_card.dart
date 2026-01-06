import 'package:flutter/material.dart';
import '../models/meal_model.dart'; // Make sure your Meal model is updated

class SuggestedMealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;

  const SuggestedMealCard({
    super.key,
    required this.meal,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 300, // Slightly wider for a good visual impact
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white, // Fallback background
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 8,
              offset: const Offset(0, 4), // More pronounced shadow
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // --- Background Image ---
              Positioned.fill(
                child: meal.mealThumb != null && meal.mealThumb!.isNotEmpty
                    ? Image.network(
                        meal.mealThumb!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                        ),
                      )
                    : Container(
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.fastfood, size: 50, color: Colors.grey),
                      ),
              ),

              // --- Gradient Overlay for text readability ---
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.0), // Start transparent
                        Colors.black.withOpacity(0.6), // End opaque at bottom
                      ],
                      stops: const [0.5, 1.0], // Gradient starts halfway down
                    ),
                  ),
                ),
              ),

              // --- Meal Info (Name and Ingredients) ---
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meal.meal,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white, // White text for contrast over dark gradient
                        shadows: [
                          Shadow( // Text shadow for better readability
                            blurRadius: 4.0,
                            color: Colors.black,
                            offset: Offset(1.0, 1.0),
                          ),
                        ],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (meal.ingredients != null && meal.ingredients!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        meal.ingredients!
                            .map((e) => e.ingredient) // Just ingredient names for brevity on card
                            .take(3) // Take only first 3 ingredients to keep it concise
                            .join(', '),
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.9), // Slightly transparent white
                          shadows: const [
                            Shadow(
                              blurRadius: 4.0,
                              color: Colors.black,
                              offset: Offset(1.0, 1.0),
                            ),
                          ],
                        ),
                        maxLines: 1, // Only one line for ingredients
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}