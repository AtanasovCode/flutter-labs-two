class Category {
  String id;
  String name;
  String img;
  String description;

  Category({
    required this.id,
    required this.name,
    required this.img,
    required this.description,
  });

  Category.fromJson(Map<String, dynamic> data)
      : id = data['idCategory'],
        name = data['strCategory'],
        img = data['strCategoryThumb'],
        description = data['strCategoryDescription'];
}