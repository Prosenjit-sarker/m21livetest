class Recipe {
  final String title;
  final String description;
  final List<dynamic> ingredients;

  Recipe({
    required this.title,
    required this.description,
    required this.ingredients,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      title: json['title'],
      description: json['description'],
      ingredients: json['ingredients'],
    );
  }
}
