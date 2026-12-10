import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';

class MealDetailScreen extends StatefulWidget {
  final MealApi api;
  final Meal meal;
  final Future<void> Function(Meal) onFavoriteToggle;
  final bool Function(String) isFavorite;

  const MealDetailScreen({
    super.key,
    required this.api,
    required this.meal,
    required this.onFavoriteToggle,
    required this.isFavorite,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  late Future<Meal?> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.api.fetchMealDetails(widget.meal.id);
  }

  Future<void> _toggle(Meal meal) async {
    await widget.onFavoriteToggle(meal);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Meal?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(appBar: AppBar(), body: const Center(child: CircularProgressIndicator()));
        }
        if (snapshot.hasError || snapshot.data == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Recipe')),
            body: Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('Could not load this recipe.'),
                FilledButton(onPressed: () => setState(() => _future = widget.api.fetchMealDetails(widget.meal.id)), child: const Text('Retry')),
              ]),
            ),
          );
        }

        final meal = snapshot.data!;
        final favorite = widget.isFavorite(meal.id);
        return Scaffold(
          appBar: AppBar(
            title: const Text('Recipe details'),
            actions: [
              IconButton(
                tooltip: favorite ? 'Remove from favorites' : 'Add to favorites',
                onPressed: () => _toggle(meal),
                icon: Icon(favorite ? Icons.favorite : Icons.favorite_border, color: favorite ? Colors.red : null),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.only(bottom: 28),
            children: [
              AspectRatio(
                aspectRatio: 16 / 10,
                child: Image.network(
                  meal.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.restaurant, size: 60),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(meal.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, children: [
                    if (meal.category.isNotEmpty) Chip(label: Text(meal.category)),
                    if (meal.area.isNotEmpty) Chip(label: Text(meal.area)),
                  ]),
                  const SizedBox(height: 18),
                  Text('Ingredients', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  if (meal.ingredients.isEmpty) const Text('Ingredient information is not available.'),
                  ...meal.ingredients.map((item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Icon(Icons.check_circle_outline, size: 19),
                          const SizedBox(width: 8),
                          Expanded(child: Text(item)),
                        ]),
                      )),
                  const SizedBox(height: 20),
                  Text('Cooking instructions', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(meal.instructions.isEmpty ? 'Instructions are not available.' : meal.instructions),
                  if (meal.youtubeUrl.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final uri = Uri.tryParse(meal.youtubeUrl);
                        if (uri != null) await launchUrl(uri, mode: LaunchMode.externalApplication);
                      },
                      icon: const Icon(Icons.play_circle_outline),
                      label: const Text('Watch recipe video'),
                    ),
                  ],
                ]),
              ),
            ],
          ),
        );
      },
    );
  }
}
