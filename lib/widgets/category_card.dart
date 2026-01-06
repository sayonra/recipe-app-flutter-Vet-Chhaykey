import 'package:flutter/material.dart';
import '../models/category_model.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100, // Card width remains 100
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          // BORDER AND SHADOW ARE COMPLETELY REMOVED for minimalist look
        ),
        // The card content must fit within the fixed height constraint of 120.0 (from HomeScreen)
        child: Column(
          children: [
            // Category Image or Placeholder Icon
            ClipRRect(
              // Only top corners rounded to match card shape
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)), 
              child: category.categoryThumb != null && category.categoryThumb!.isNotEmpty
                  ? Image.network(
                      category.categoryThumb!,
                      width: double.infinity, 
                      height: 60, // Fixed height to prevent overflow
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: double.infinity,
                        height: 60,
                        color: Colors.grey.shade100,
                        child: Icon(Icons.broken_image, size: 35, color: Colors.grey),
                      ),
                    )
                  : Container(
                      width: double.infinity,
                      height: 60, // Fixed height to prevent overflow
                      color: Colors.grey.shade100,
                      child: Icon(Icons.category, size: 35, color: Colors.grey.shade500),
                    ),
            ),
            const SizedBox(height: 4), // Small spacing after image
            
            // Category Name (Truncation check implemented)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                category.category,
                textAlign: TextAlign.center,
                maxLines: 2, // ALLOWS UP TO TWO LINES
                overflow: TextOverflow.ellipsis, // SHOWS '...' IF IT EXCEEDS 2 LINES
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: Colors.grey.shade800,
                ),
              ),
            ),
            const SizedBox(height: 4), // Padding at the bottom
          ],
        ),
      ),
    );
  }
}