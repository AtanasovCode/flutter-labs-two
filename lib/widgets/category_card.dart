import 'package:material_ui/material_ui.dart';

import '../model/category_model.dart';

class CategoryCard extends StatelessWidget {
  final Category category;

  const CategoryCard({super.key, required this.category});

  @override 
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: ListTile(
          leading: Image.network(category.img, width: 80),
          title: Text(category.name),
          subtitle: Text(
            category.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: const Color.fromARGB(255, 157, 152, 152))
            ),
        ),
      ),
    );
  }
}
