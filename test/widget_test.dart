
import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/category.dart';

void main() {
  group('Category Model Tests', () {
    test('creates a category from valid JSON', () {
      final json = {
        'idCategory': '1',
        'strCategory': 'Chicken',
        'strCategoryThumb': 'https://example.com/chicken.jpg',
        'strCategoryDescription': 'Chicken recipes',
      };

      final category = Category.fromJson(json);

      expect(category.id, '1');
      expect(category.name, 'Chicken');
      expect(
        category.imageUrl,
        'https://example.com/chicken.jpg',
      );
      expect(category.description, 'Chicken recipes');
    });

    test('uses default values when JSON fields are missing', () {
      final category = Category.fromJson({});

      expect(category.id, '');
      expect(category.name, 'Unknown');
      expect(category.imageUrl, '');
      expect(category.description, '');
    });

    test('converts numeric IDs into strings', () {
      final category = Category.fromJson({
        'idCategory': 5,
        'strCategory': 'Seafood',
      });

      expect(category.id, '5');
    });
  });
}
