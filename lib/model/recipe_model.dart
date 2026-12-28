class Recipe {
  final String name;
  final String img;
  final String instructions;

  const Recipe({
    required this.name,
    required this.img,
    required this.instructions,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      name: json['strMeal'] as String,
      img: json['strMealThumb'] as String,
      instructions: json['strInstructions'] as String? ?? '',
    );
  }
}