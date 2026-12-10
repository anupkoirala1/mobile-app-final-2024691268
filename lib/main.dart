import 'package:flutter/material.dart';

import 'models/meal.dart';
import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'services/favorites_storage.dart';
import 'services/meal_api.dart';
import 'screens/meal_detail_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RecipeExplorerApp());
}

class RecipeExplorerApp extends StatefulWidget {
  const RecipeExplorerApp({super.key});

  @override
  State<RecipeExplorerApp> createState() => _RecipeExplorerAppState();
}

class _RecipeExplorerAppState extends State<RecipeExplorerApp> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();
  List<Meal> _favorites = [];
  bool _darkMode = false;
  bool _loadingFavorites = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final loaded = await _storage.loadFavorites();
    if (!mounted) return;
    setState(() {
      _favorites = loaded;
      _loadingFavorites = false;
    });
  }

  Future<void> _toggleFavorite(Meal meal) async {
    final exists = _favorites.any((item) => item.id == meal.id);
    final updated = [..._favorites];
    if (exists) {
      updated.removeWhere((item) => item.id == meal.id);
    } else {
      updated.add(meal);
    }
    setState(() => _favorites = updated);
    await _storage.saveFavorites(updated);
  }

  bool _isFavorite(String id) => _favorites.any((meal) => meal.id == id);

  @override
  void dispose() {
    _api.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlavorFind',
      debugShowCheckedModeBanner: false,
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFDC6545)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFFBF8),
        appBarTheme: const AppBarTheme(centerTitle: false),
        cardTheme: CardThemeData(elevation: 1, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE98A6D), brightness: Brightness.dark),
        useMaterial3: true,
        cardTheme: CardThemeData(elevation: 1, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
      ),
      home: _loadingFavorites
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : MainNavigation(
              api: _api,
              favorites: _favorites,
              onFavoriteToggle: _toggleFavorite,
              isFavorite: _isFavorite,
              darkMode: _darkMode,
              onDarkModeChanged: (value) => setState(() => _darkMode = value),
            ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  final MealApi api;
  final List<Meal> favorites;
  final Future<void> Function(Meal) onFavoriteToggle;
  final bool Function(String) isFavorite;
  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;

  const MainNavigation({
    super.key,
    required this.api,
    required this.favorites,
    required this.onFavoriteToggle,
    required this.isFavorite,
    required this.darkMode,
    required this.onDarkModeChanged,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _index = 0;

  Future<void> _randomMeal() async {
    try {
      final meal = await widget.api.fetchRandomMeal();
      if (!mounted) return;
      if (meal == null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No random recipe was returned.')));
        return;
      }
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
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not load a random recipe. Check your connection.')));
      }
    }
  }

  void _showAbout() {
    showAboutDialog(
      context: context,
      applicationName: 'FlavorFind',
      applicationVersion: '1.0.0',
      children: const [
        SizedBox(height: 12),
        CircleAvatar(radius: 34, child: Icon(Icons.person, size: 38)),
        SizedBox(height: 12),
        Text('Student: Koirala Anup'),
        Text('Student ID: 2024691268'),
        SizedBox(height: 8),
        Text('Replace the profile icon with your own photo before submission.'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(api: widget.api, onFavoriteToggle: widget.onFavoriteToggle, isFavorite: widget.isFavorite),
      SearchScreen(api: widget.api, onFavoriteToggle: widget.onFavoriteToggle, isFavorite: widget.isFavorite),
      FavoritesScreen(
        api: widget.api,
        favorites: widget.favorites,
        onFavoriteToggle: widget.onFavoriteToggle,
        isFavorite: widget.isFavorite,
      ),
    ];
    final titles = ['Discover recipes', 'Search recipes', 'Your favorites'];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_index], style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(tooltip: 'Random meal', onPressed: _randomMeal, icon: const Icon(Icons.shuffle)),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'theme') widget.onDarkModeChanged(!widget.darkMode);
              if (value == 'about') _showAbout();
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'theme',
                child: Row(children: [
                  Icon(widget.darkMode ? Icons.light_mode : Icons.dark_mode),
                  const SizedBox(width: 10),
                  Text(widget.darkMode ? 'Light mode' : 'Dark mode'),
                ]),
              ),
              const PopupMenuItem(
                value: 'about',
                child: Row(children: [Icon(Icons.info_outline), SizedBox(width: 10), Text('About')]),
              ),
            ],
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Favorites'),
        ],
      ),
    );
  }
}
