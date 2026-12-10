import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final MealApi api;
  final List<Meal> favorites;
  final Future<void> Function(Meal) onFavoriteToggle;
  final bool Function(String) isFavorite;

  const FavoritesScreen({
    super.key,
    required this.api,
    required this.favorites,
    required this.onFavoriteToggle,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) {
      return const Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.favorite_border, size: 56),
          SizedBox(height: 12),
          Text('No favorites yet. Save recipes with the heart button.'),
        ]),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: favorites.length,
      itemBuilder: (_, index) {
        final meal = favorites[index];
        return Card(
          child: ListTile(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MealDetailScreen(
                  api: api,
                  meal: meal,
                  onFavoriteToggle: onFavoriteToggle,
                  isFavorite: isFavorite,
                ),
              ),
            ),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(meal.imageUrl, width: 58, height: 58, fit: BoxFit.cover),
            ),
            title: Text(meal.name),
            subtitle: Text(meal.category),
            trailing: IconButton(
              tooltip: 'Remove favorite',
              icon: const Icon(Icons.favorite, color: Colors.red),
              onPressed: () => onFavoriteToggle(meal),
            ),
          ),
        );
      },
    );
  }
}
