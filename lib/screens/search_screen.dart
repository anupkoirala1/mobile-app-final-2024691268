import 'dart:async';

import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final MealApi api;
  final Future<void> Function(Meal) onFavoriteToggle;
  final bool Function(String) isFavorite;

  const SearchScreen({
    super.key,
    required this.api,
    required this.onFavoriteToggle,
    required this.isFavorite,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  Future<List<Meal>>? _future;
  bool _searched = false;

  void _search(String value) {
    _debounce?.cancel();
    if (value.trim().isEmpty) {
      setState(() {
        _future = null;
        _searched = false;
      });
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 450), () {
      if (!mounted) return;
      setState(() {
        _searched = true;
        _future = widget.api.searchMeals(value.trim());
      });
    });
  }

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
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: TextField(
          controller: _controller,
          onChanged: _search,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: 'Search meals, e.g. chicken',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(
              onPressed: () {
                _controller.clear();
                _search('');
              },
              icon: const Icon(Icons.clear),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
      ),
      Expanded(
        child: !_searched
            ? const Center(child: Text('Search for a meal to get started.'))
            : FutureBuilder<List<Meal>>(
                future: _future,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return const Center(child: Text('Search failed. Check your connection and try again.'));
                  }
                  final meals = snapshot.data ?? [];
                  if (meals.isEmpty) return const Center(child: Text('No meals found. Try another name.'));
                  return ListView.builder(
                    itemCount: meals.length,
                    itemBuilder: (_, index) => ListTile(
                      onTap: () => _openMeal(meals[index]),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(meals[index].imageUrl, width: 56, height: 56, fit: BoxFit.cover),
                      ),
                      title: Text(meals[index].name),
                      subtitle: Text(meals[index].area),
                      trailing: const Icon(Icons.chevron_right),
                    ),
                  );
                },
              ),
      ),
    ]);
  }
}
