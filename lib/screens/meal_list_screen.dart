import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class MealListScreen extends StatefulWidget {
  final MealApi api;
  final String category;
  final Future<void> Function(Meal) onFavoriteToggle;
  final bool Function(String) isFavorite;

  const MealListScreen({
    super.key,
    required this.api,
    required this.category,
    required this.onFavoriteToggle,
    required this.isFavorite,
  });

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  late Future<List<Meal>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.api.fetchMealsByCategory(widget.category);
  }

  void _retry() => setState(() => _future = widget.api.fetchMealsByCategory(widget.category));

  void _openMeal(Meal meal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MealDetailScreen(
          api: widget.api,
          meal: meal,
          onFavoriteToggle: widget.onFavoriteToggle,
          isFavorite: widget.isFavorite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: FutureBuilder<List<Meal>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return _Message(message: 'Could not load meals.', onRetry: _retry);
          }
          final meals = snapshot.data ?? [];
          if (meals.isEmpty) return const Center(child: Text('No meals found in this category.'));
          return RefreshIndicator(
            onRefresh: () async => _retry(),
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              itemCount: meals.length,
              itemBuilder: (_, index) => Card(
                child: ListTile(
                  onTap: () => _openMeal(meals[index]),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      meals[index].imageUrl,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.restaurant),
                    ),
                  ),
                  title: Text(meals[index].name),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _Message({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(message),
          const SizedBox(height: 8),
          FilledButton(onPressed: onRetry, child: const Text('Retry')),
        ]),
      );
}
