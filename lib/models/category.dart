/// One meal category, for example "Seafood" or "Dessert".
class Category {
  final String id;
  final String name;
  final String thumbnail;
  final String description;

  Category({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  /// Turns one JSON object from categories.php into a Category object.
  /// "?? ''" means: if the value is null, use an empty string instead.
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: (json['idCategory'] ?? '').toString(),
      name: (json['strCategory'] ?? '').toString(),
      thumbnail: (json['strCategoryThumb'] ?? '').toString(),
      description: (json['strCategoryDescription'] ?? '').toString(),
    );
  }
}
