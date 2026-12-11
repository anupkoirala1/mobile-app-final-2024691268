
import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/meal.dart';

void main() {
  group('Meal Model Tests', () {
    test('creates a meal from valid JSON', () {
      final meal = Meal.fromJson({
        'idMeal': '52772',
        'strMeal': 'Teriyaki Chicken',
        'strMealThumb': 'https://example.com/chicken.jpg',
        'strCategory': 'Chicken',
        'strArea': 'Japanese',
        'strInstructions': 'Cook the chicken.',
        'strYoutube': 'https://youtube.com/example',
        'strIngredient1': 'Chicken',
        'strMeasure1': '500g',
      });

      expect(meal.id, '52772');
      expect(meal.name, 'Teriyaki Chicken');
      expect(meal.category, 'Chicken');
      expect(meal.area, 'Japanese');
      expect(meal.ingredients.length, 1);
      expect(meal.ingredients.first.name, 'Chicken');
      expect(meal.ingredients.first.measure, '500g');
    });

    test('ignores empty and null ingredients', () {
      final meal = Meal.fromJson({
        'strIngredient1': 'Chicken',
        'strMeasure1': '500g',
        'strIngredient2': '',
        'strIngredient3': 'null',
        'strIngredient4': 'Garlic',
        'strMeasure4': 'null',
      });

      expect(meal.ingredients.length, 2);
      expect(meal.ingredients[0].name, 'Chicken');
      expect(meal.ingredients[1].name, 'Garlic');
      expect(meal.ingredients[1].measure, '');
    });

    test('converts meal IDs into strings', () {
      final meal = Meal.fromJson({
        'idMeal': 12345,
      });

      expect(meal.id, '12345');
    });

    test('provides ingredient display text correctly', () {
      const ingredientWithMeasure = MealIngredient(
        name: 'Flour',
        measure: '2 cups',
      );

      const ingredientWithoutMeasure = MealIngredient(
        name: 'Salt',
        measure: '',
      );

      expect(ingredientWithMeasure.displayText, '2 cups Flour');
      expect(ingredientWithoutMeasure.displayText, 'Salt');
    });

    test('converts meal to JSON and restores saved meal', () {
      final original = const Meal(
        id: '123',
        name: 'Chicken Curry',
        imageUrl: 'https://example.com/curry.jpg',
        category: 'Chicken',
        area: 'Indian',
        instructions: 'Cook until ready.',
        youtubeUrl: 'https://youtube.com/example',
        ingredients: const [
          MealIngredient(name: 'Chicken', measure: '500g'),
          MealIngredient(name: 'Salt', measure: '1 tsp'),
        ],
      );

      final restored = Meal.fromStoredJson(original.toJson());

      expect(restored.id, original.id);
      expect(restored.name, original.name);
      expect(restored.category, original.category);
      expect(restored.area, original.area);
      expect(restored.ingredients.length, 2);
      expect(restored.ingredients[0].name, 'Chicken');
      expect(restored.ingredients[0].measure, '500g');
    });

    test('supports previously saved string ingredients', () {
      final restored = Meal.fromStoredJson({
        'idMeal': '456',
        'strMeal': 'Old Favorite',
        'strMealThumb': 'https://example.com/old.jpg',
        'ingredients': ['Chicken', 'Garlic'],
      });

      expect(restored.ingredients.length, 2);
      expect(restored.ingredients[0].name, 'Chicken');
      expect(restored.ingredients[0].measure, '');
      expect(restored.ingredients[1].name, 'Garlic');
    });
  });
}
