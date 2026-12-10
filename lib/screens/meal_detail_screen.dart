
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
  late Future<dynamic> _mealFuture;
  bool _favoriteLoading = false;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  void _loadMeal() {
    _mealFuture = widget.api.fetchMealDetails(widget.meal.id);
  }

  Future<void> _retry() async {
    setState(_loadMeal);
    await _mealFuture;
  }

  Future<void> _toggleFavorite(Meal meal) async {
    if (_favoriteLoading) return;

    setState(() => _favoriteLoading = true);

    try {
      await widget.onFavoriteToggle(meal);
    } finally {
      if (mounted) {
        setState(() => _favoriteLoading = false);
      }
    }
  }

  Future<void> _openYoutube(String url) async {
    final uri = Uri.tryParse(url);

    if (uri == null ||
        !uri.hasScheme ||
        !['http', 'https'].contains(uri.scheme)) {
      _showMessage('The video link is not valid.');
      return;
    }

    try {
      final opened = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!opened && mounted) {
        _showMessage('Unable to open the video.');
      }
    } catch (_) {
      if (mounted) {
        _showMessage('Unable to open the video.');
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: FutureBuilder<dynamic>(
        future: _mealFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return _ErrorView(onRetry: _retry);
          }

          final meal = snapshot.data as Meal? ?? widget.meal;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                backgroundColor: colors.surface,
                foregroundColor: colors.onSurface,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded),
                  onPressed: () => Navigator.pop(context),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: IconButton.filledTonal(
                      tooltip: 'Favorite',
                      onPressed: _favoriteLoading
                          ? null
                          : () => _toggleFavorite(meal),
                      icon: _favoriteLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : Icon(
                              widget.isFavorite(meal.id)
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              color: widget.isFavorite(meal.id)
                                  ? colors.error
                                  : null,
                            ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Hero(
                    tag: 'meal-${meal.id}',
                    child: Image.network(
                      meal.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: colors.surfaceContainerHighest,
                        child: Icon(
                          Icons.restaurant_rounded,
                          size: 72,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 36),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    if (meal.category.isNotEmpty ||
                        meal.area.isNotEmpty)
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (meal.category.isNotEmpty)
                            _InfoChip(
                              icon: Icons.restaurant_menu_rounded,
                              label: meal.category,
                            ),
                          if (meal.area.isNotEmpty)
                            _InfoChip(
                              icon: Icons.public_rounded,
                              label: meal.area,
                            ),
                        ],
                      ),

                    const SizedBox(height: 16),

                    Text(
                      meal.name,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                            letterSpacing: -0.6,
                          ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Discover the ingredients and follow the steps '
                      'to prepare this delicious recipe.',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.5,
                          ),
                    ),

                    const SizedBox(height: 30),

                    _SectionHeading(
                      title: 'Ingredients',
                      subtitle:
                          '${meal.ingredients.length} items',
                    ),

                    const SizedBox(height: 14),

                    if (meal.ingredients.isEmpty)
                      const _EmptySection(
                        message: 'No ingredients available.',
                      )
                    else
                      Container(
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          children: [
                            for (var i = 0;
                                i < meal.ingredients.length;
                                i++) ...[
                              _IngredientRow(
                                ingredient: meal.ingredients[i],
                                index: i + 1,
                              ),
                              if (i != meal.ingredients.length - 1)
                                Divider(
                                  height: 1,
                                  indent: 16,
                                  endIndent: 16,
                                  color: colors.outlineVariant,
                                ),
                            ],
                          ],
                        ),
                      ),

                    const SizedBox(height: 32),

                    const _SectionHeading(
                      title: 'Cooking Instructions',
                      subtitle: 'Follow the steps',
                    ),

                    const SizedBox(height: 14),

                    if (meal.instructions.trim().isEmpty)
                      const _EmptySection(
                        message: 'No cooking instructions available.',
                      )
                    else
                      ..._instructionSteps(meal.instructions).asMap().entries.map(
                        (entry) => _InstructionRow(
                          number: entry.key + 1,
                          instruction: entry.value,
                        ),
                      ),

                    if (meal.youtubeUrl.trim().isNotEmpty) ...[
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () =>
                              _openYoutube(meal.youtubeUrl),
                          icon: const Icon(Icons.play_circle_fill_rounded),
                          label: const Text('Watch Recipe Tutorial'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  List<String> _instructionSteps(String instructions) {
    return instructions
        .replaceAll('\r\n', '\n')
        .split(RegExp(r'\n+'))
        .map((step) => step.trim())
        .where((step) => step.isNotEmpty)
        .toList();
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15,
            color: colors.onSecondaryContainer,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: colors.onSecondaryContainer,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeading({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}

class _IngredientRow extends StatelessWidget {
  final MealIngredient ingredient;
  final int index;

  const _IngredientRow({
    required this.ingredient,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 13,
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              '$index',
              style: TextStyle(
                color: colors.onPrimaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              ingredient.name,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            ingredient.measure.isEmpty
                ? 'As needed'
                : ingredient.measure,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}

class _InstructionRow extends StatelessWidget {
  final int number;
  final String instruction;

  const _InstructionRow({
    required this.number,
    required this.instruction,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Text(
              '$number',
              style: TextStyle(
                color: colors.onPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text(
                instruction,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      height: 1.6,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptySection extends StatelessWidget {
  final String message;

  const _EmptySection({required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        message,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final Future<void> Function() onRetry;

  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              size: 52,
            ),
            const SizedBox(height: 16),
            Text(
              'Could not load this recipe',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Please check your internet connection and try again.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}
