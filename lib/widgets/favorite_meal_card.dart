import 'package:flutter/material.dart';
import 'package:lab2/models/meal_detail.dart';

class FavoriteMealCard extends StatelessWidget {
  final MealDetail meal;
  final VoidCallback onTap;
  final VoidCallback onRemoveFavorite;
  const FavoriteMealCard({super.key, required this.meal, required this.onTap, required this.onRemoveFavorite});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            // 1. Thumbnail image on the left
            Image.network(
              meal.thumbnail,
              width: 100,
              height: 100,
              fit: BoxFit.cover, // Fixed incomplete fit!
              errorBuilder: (_, __, ___) => Container(
                width: 100,
                height: 100,
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image),
              ),
            ),
            const SizedBox(width: 12),

            // 2. Meal Name and Area in the middle (Expanded takes up remaining space)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    meal.area,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // 3. Favorite button on the right (No Positioned needed!)
            IconButton(
              icon: const Icon(Icons.favorite, color: Colors.red),
              onPressed: onRemoveFavorite,
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
