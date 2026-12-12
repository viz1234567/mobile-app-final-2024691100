import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/meal.dart';

void main() {
  test('Meal.fromJson reads fields and keeps only non-empty ingredients', () {
    final meal = Meal.fromJson({
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strMealThumb': 'https://example.com/a.jpg',
      'strCategory': 'Chicken',
      'strArea': 'Japanese',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': '',
      'strMeasure2': '',
    });

    expect(meal.name, 'Teriyaki Chicken Casserole');
    expect(meal.area, 'Japanese');
    expect(meal.ingredients, ['3/4 cup soy sauce']);
  });
}
