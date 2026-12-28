import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

import '../model/recipe_model.dart';

class RecipePage extends StatefulWidget {
  final String mealId;

  const RecipePage({super.key, required this.mealId});

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  late Future<Recipe> _recipe;

  @override
  void initState() {
    super.initState();
    _recipe = fetchRecipe();
  }

  Future<Recipe> fetchRecipe() async {
    final url = Uri.https(
      'www.themealdb.com',
      '/api/json/v1/1/lookup.php',
      {'i': widget.mealId},
    );
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Something went wrong! ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return Recipe.fromJson(data['meals'][0] as Map<String, dynamic>);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe')),
      body: FutureBuilder<Recipe>(
        future: _recipe,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final recipe = snapshot.data!;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  recipe.img,
                  height: MediaQuery.sizeOf(context).height * 0.25,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recipe.name,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      Text(recipe.instructions),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}