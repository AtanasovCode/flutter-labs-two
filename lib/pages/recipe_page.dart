import 'package:material_ui/material_ui.dart';

class RecipePage extends StatefulWidget {
  final String mealId;

  const RecipePage({super.key, required this.mealId});

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe')),
      body: Center(
        child: Text(widget.mealId),
      ),
    );
  }
}