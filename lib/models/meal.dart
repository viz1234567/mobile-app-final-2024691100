/// One meal.
///
/// filter.php and search.php/lookup.php return different amounts of data.
/// filter.php only gives id, name and thumbnail, so the other fields
/// can be null (category, area, instructions) or empty (ingredients).
class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String? category;
  final String? area;
  final String? instructions;
  final List<String> ingredients; // e.g. "3/4 cup soy sauce"

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category,
    this.area,
    this.instructions,
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    // Ingredients are not a list in the JSON. They are 20 separate fields:
    // strIngredient1..strIngredient20 and strMeasure1..strMeasure20.
    // We loop from 1 to 20 and keep only the ones that are not empty.
    final ingredients = <String>[];
    for (int i = 1; i <= 20; i++) {
      final name = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (name != null && name.toString().trim().isNotEmpty) {
        ingredients.add('${measure ?? ''} $name'.trim());
      }
    }

    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? '').toString(),
      thumbnail: (json['strMealThumb'] ?? '').toString(),
      category: json['strCategory'],
      area: json['strArea'],
      instructions: json['strInstructions'],
      ingredients: ingredients,
    );
  }

  /// Turns the meal into a Map so it can be saved as text in
  /// shared_preferences. Only the fields needed for the Favorites list
  /// are saved. It uses the same keys as the API, so Meal.fromJson can
  /// read it back.
  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': thumbnail,
      'strCategory': category,
      'strArea': area,
    };
  }
}
