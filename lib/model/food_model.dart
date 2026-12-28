class Food {
  final String id;
  final String name;
  final String img;
  final String? area;
  final String? country;

  const Food({
      required this.id, 
      required this.name, 
      required this.img,
      this.area,
      this.country
      });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      img: json['strMealThumb'] as String,
      area: json['strArea'] as String?,
      country: json['strCountry'] as String?
    );
  }
}