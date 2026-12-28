import "package:material_ui/material_ui.dart";


class FoodPage extends StatelessWidget {


      final String categoryId;

  const FoodPage({ 
    super.key, 
    required this.categoryId 
    });

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: Text(categoryId)
      );
    }
}