
class MealIngredient {
  final String name;
  final String measure;

  const MealIngredient({
    required this.name,
    required this.measure,
  });

  factory MealIngredient.fromJson(Map<String, dynamic> json) {
    return MealIngredient(
      name: (json['name'] ?? '').toString(),
      measure: (json['measure'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'measure': measure,
      };

  String get displayText =>
      measure.trim().isEmpty ? name : '$measure $name';
}

class Meal {
  final String id;
  final String name;
  final String imageUrl;
  final String category;
  final String area;
  final String instructions;
  final String youtubeUrl;
  final List<MealIngredient> ingredients;

  const Meal({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.youtubeUrl = '',
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    final ingredients = <MealIngredient>[];

    for (var i = 1; i <= 20; i++) {
      final name =
          (json['strIngredient$i'] ?? '').toString().trim();

      final measure =
          (json['strMeasure$i'] ?? '').toString().trim();

      if (name.isNotEmpty && name.toLowerCase() != 'null') {
        ingredients.add(
          MealIngredient(
            name: name,
            measure: measure.toLowerCase() == 'null' ? '' : measure,
          ),
        );
      }
    }

    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? 'Unknown meal').toString(),
      imageUrl: (json['strMealThumb'] ?? '').toString(),
      category: (json['strCategory'] ?? '').toString(),
      area: (json['strArea'] ?? '').toString(),
      instructions: (json['strInstructions'] ?? '').toString(),
      youtubeUrl: (json['strYoutube'] ?? '').toString(),
      ingredients: ingredients,
    );
  }

  Map<String, dynamic> toJson() => {
        'idMeal': id,
        'strMeal': name,
        'strMealThumb': imageUrl,
        'strCategory': category,
        'strArea': area,
        'strInstructions': instructions,
        'strYoutube': youtubeUrl,
        'ingredients': ingredients.map((item) => item.toJson()).toList(),
      };

  factory Meal.fromStoredJson(Map<String, dynamic> json) {
    final storedIngredients = json['ingredients'] as List<dynamic>? ?? [];

    final ingredients = <MealIngredient>[];

    for (final item in storedIngredients) {
      if (item is Map<String, dynamic>) {
        ingredients.add(MealIngredient.fromJson(item));
      } else if (item is String) {
        // Backward compatibility with the previous saved format.
        ingredients.add(
          MealIngredient(
            name: item,
            measure: '',
          ),
        );
      }
    }

    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? '').toString(),
      imageUrl: (json['strMealThumb'] ?? '').toString(),
      category: (json['strCategory'] ?? '').toString(),
      area: (json['strArea'] ?? '').toString(),
      instructions: (json['strInstructions'] ?? '').toString(),
      youtubeUrl: (json['strYoutube'] ?? '').toString(),
      ingredients: ingredients,
    );
  }
}
